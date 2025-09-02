import { onDocumentUpdated } from 'firebase-functions/v2/firestore';
import { initializeApp } from 'firebase-admin/app';
import { getFirestore } from 'firebase-admin/firestore';
import { getMessaging } from 'firebase-admin/messaging';
initializeApp();


export const sendOrderStatusNotification = onDocumentUpdated('orders/{orderId}', async (event) => {
    try {
        const db = getFirestore();
        const messaging = getMessaging();

        const beforeData = event.data.before.data();
        const afterData = event.data.after.data();
        const orderId = event.params.orderId;

        if (beforeData.status === afterData.status) {
            console.log('Status not changed, skipping notification');
            return null;
        }

        const newStatus = afterData.status;
        console.log(`Order ${orderId} status changed to: ${newStatus}`);
        if (newStatus === 'Approved' || newStatus === 'Rejected') {
            const userDoc = await db.collection('users')
                .doc(afterData.userId)
                .get();

            if (!userDoc.exists || !userDoc.data()?.fcmToken) {
                console.error('User or FCM token not found');
                return null;
            }

            const userFcmToken = userDoc.data().fcmToken;
            let notificationTitle, notificationBody;

            if (newStatus === 'Approved') {
                notificationTitle = '✅ Order Confirmed!';
                notificationBody = `Your order #${orderId.substring(0, 8)} has been approved and is being prepared.`;
            } else if (newStatus === 'Rejected') {
                notificationTitle = '❌ Order Declined';
                notificationBody = `Sorry, your order #${orderId.substring(0, 8)} has been declined by the restaurant.`;
            }

            const message = {
                token: userFcmToken,
                notification: {
                    title: notificationTitle,
                    body: notificationBody
                },
                data: {
                    orderId: orderId,
                    restaurantId: afterData.restaurantId,
                    status: newStatus,
                    type: 'order_status_update'
                }
            };

            const response = await messaging.send(message);
            console.log('Status notification sent to user:', response);
            return response;
        }

        if (newStatus === 'Cancelled') {
            const ownerDoc = await db.collection('owners')
                .doc(afterData.restaurantId)
                .get();

            if (!ownerDoc.exists || !ownerDoc.data()?.fcmToken) {
                console.error('owner or FCM token not found');
                return null;
            }

            const ownerFcmToken = ownerDoc.data().fcmToken;

            const message = {
                token: ownerFcmToken,
                notification: {
                    title: '⚠️ Order Cancelled',
                    body: `Order #${orderId.substring(0, 8)} has been cancelled by the customer.`
                },
                data: {
                    orderId: orderId,
                    userId: afterData.userId,
                    status: newStatus,
                    type: 'order_cancelled'
                }
            };

            const response = await messaging.send(message);
            console.log('Cancellation notification sent to restaurant:', response);
            return response;
        }

        console.log('Status not handled, skipping notification');
        return null;

    } catch (error) {
        console.error('Error sending status notification:', error);
        return null;
    }
});
