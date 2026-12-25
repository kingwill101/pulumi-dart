import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAuthUser.
class const GetAuthUserResult({
  final String? createdAt,
  final String? email,
  final bool? emailVerification,
  final String? id,
  final List<String>? labels,
  final String? name,
  final String? phone,
  final bool? phoneVerification,
  final String? projectId,
  final bool? status,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'email': ?email,
      'emailVerification': ?emailVerification,
      'id': ?id,
      'labels': ?labels,
      'name': ?name,
      'phone': ?phone,
      'phoneVerification': ?phoneVerification,
      'projectId': ?projectId,
      'status': ?status,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      emailVerification: pulumi.decodeOptional(
        map['emailVerification'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      phone: pulumi.decodeOptional(map['phone'], pulumi.decodeString),
      phoneVerification: pulumi.decodeOptional(
        map['phoneVerification'],
        pulumi.decodeBool,
      ),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeBool),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
