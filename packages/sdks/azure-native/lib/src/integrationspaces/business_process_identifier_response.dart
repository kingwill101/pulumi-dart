// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of business process identifier.
class const BusinessProcessIdentifierResponse({
  /// The property name of the business process identifier.
  final pulumi.Input<String?>? propertyName,

  /// The property type of the business process identifier.
  final pulumi.Input<String?>? propertyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'propertyName': ?propertyName,
      'propertyType': ?propertyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      propertyName: pulumi.decodeOptionalInput(
        map['propertyName'],
        pulumi.decodeString,
      ),
      propertyType: pulumi.decodeOptionalInput(
        map['propertyType'],
        pulumi.decodeString,
      ),
    );
  }
}
