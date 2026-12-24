// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ApiOperationTag resources.
class const ApiOperationTagState({
  /// The ID of the API Management API Operation. Changing this forces a new API Management API Operation Tag to be created.
  final pulumi.Input<String?>? apiOperationId,

  /// The display name of the API Management API Operation Tag.
  final pulumi.Input<String?>? displayName,

  /// The name which should be used for this API Management API Operation Tag. Changing this forces a new API Management API Operation Tag to be created. The name must be unique in the API Management Service.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiOperationId': ?apiOperationId,
      'displayName': ?displayName,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiOperationId: pulumi.decodeOptionalInput(
        map['apiOperationId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
