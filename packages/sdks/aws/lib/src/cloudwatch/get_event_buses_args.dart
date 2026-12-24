// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudwatch_get_event_buses_get_event_buses_args_doc}
/// Arguments for getEventBuses.
/// {@endtemplate}
/// {@macro pulumi_cloudwatch_get_event_buses_get_event_buses_args_doc}
class const GetEventBusesArgs({
  /// Specifying this limits the results to only those event buses with names that start with the specified prefix.
  final pulumi.Input<String?>? namePrefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'namePrefix': ?namePrefix, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
