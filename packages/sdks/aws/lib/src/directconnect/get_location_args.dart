// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_directconnect_get_location_get_location_args_doc}
/// Arguments for getLocation.
/// {@endtemplate}
/// {@macro pulumi_directconnect_get_location_get_location_args_doc}
class const GetLocationArgs({
  /// Code for the location to retrieve.
  required final pulumi.Input<String> locationCode,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'locationCode': locationCode, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locationCode: pulumi.decodeInput(
        map['locationCode'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
