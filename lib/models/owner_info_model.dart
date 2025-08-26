class OwnerInfoModel {
  String firstName;
  String? lastName;
  String? email;
  String mobileNumber;
  String? docId;
  String? ownerId;
  DateTime createdOn;
  DateTime updatedOn;

  OwnerInfoModel({
    required this.firstName,
    this.lastName,
    this.email,
    required this.mobileNumber,
    this.docId,
    this.ownerId,
    required this.createdOn,
    required this.updatedOn,
  });

  Map<String, dynamic> toMap() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'mobileNumber': mobileNumber,
      'docId': docId,
      'ownerId': ownerId,
      'createdOn': createdOn,
      'updatedOn': updatedOn,
    };
  }
}
