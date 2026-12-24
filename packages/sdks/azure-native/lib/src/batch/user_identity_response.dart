// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_user_specification_response.dart';

/// Specify either the userName or autoUser property, but not both.
class const UserIdentityResponse({
  /// The userName and autoUser properties are mutually exclusive; you must specify one but not both.
  final pulumi.Input<AutoUserSpecificationResponse?>? autoUser,

  /// The userName and autoUser properties are mutually exclusive; you must specify one but not both.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUser':
          ?pulumi.Input.mapOptionalInputValue<
            AutoUserSpecificationResponse,
            Map<String, dynamic>
          >(autoUser, (value) => value.toMap()),
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUser: pulumi.decodeOptionalObjectInput(
        map['autoUser'],
        AutoUserSpecificationResponse.fromMap,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
