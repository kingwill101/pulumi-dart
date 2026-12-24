// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The appliance package support URLs.
class const ApplicationPackageSupportUrlsResponse({
  /// The government cloud support URL.
  final pulumi.Input<String?>? governmentCloud,

  /// The public azure support URL.
  final pulumi.Input<String?>? publicAzure,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'governmentCloud': ?governmentCloud,
      'publicAzure': ?publicAzure,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      governmentCloud: pulumi.decodeOptionalInput(
        map['governmentCloud'],
        pulumi.decodeString,
      ),
      publicAzure: pulumi.decodeOptionalInput(
        map['publicAzure'],
        pulumi.decodeString,
      ),
    );
  }
}
