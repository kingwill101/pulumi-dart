// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainAdvancedSecurityOptionsMasterUserOptions({
  /// ARN for the main user. Only specify if `internalUserDatabaseEnabled` is not set or set to `false`.
  final pulumi.Input<String?>? masterUserArn,

  /// Main user's username, which is stored in the Amazon Elasticsearch Service domain's internal database. Only specify if `internalUserDatabaseEnabled` is set to `true`.
  final pulumi.Input<String?>? masterUserName,

  /// Main user's password, which is stored in the Amazon Elasticsearch Service domain's internal database. Only specify if `internalUserDatabaseEnabled` is set to `true`.
  final pulumi.Input<String?>? masterUserPassword,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'masterUserArn': ?masterUserArn,
      'masterUserName': ?masterUserName,
      'masterUserPassword': ?masterUserPassword,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      masterUserArn: pulumi.decodeOptionalInput(
        map['masterUserArn'],
        pulumi.decodeString,
      ),
      masterUserName: pulumi.decodeOptionalInput(
        map['masterUserName'],
        pulumi.decodeString,
      ),
      masterUserPassword: pulumi.decodeOptionalInput(
        map['masterUserPassword'],
        pulumi.decodeString,
      ),
    );
  }
}
