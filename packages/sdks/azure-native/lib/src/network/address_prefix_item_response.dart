// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Address prefix item.
class const AddressPrefixItemResponse({
  /// Address prefix.
  final pulumi.Input<String?>? addressPrefix,

  /// Address prefix type.
  final pulumi.Input<String?>? addressPrefixType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefix': ?addressPrefix,
      'addressPrefixType': ?addressPrefixType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefix: pulumi.decodeOptionalInput(
        map['addressPrefix'],
        pulumi.decodeString,
      ),
      addressPrefixType: pulumi.decodeOptionalInput(
        map['addressPrefixType'],
        pulumi.decodeString,
      ),
    );
  }
}
