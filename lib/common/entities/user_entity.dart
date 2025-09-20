class UserEntity {
  final String uid;
  final String userName;
  final String email;

  UserEntity({required this.uid, required this.userName, required this.email});

  factory UserEntity.fromMap(Map<String, dynamic> map) {
    return UserEntity(
      uid: map['uid'] as String,
      email: map['email'] as String,
      userName: map['userName'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'userName': userName,
    };
  }
}
