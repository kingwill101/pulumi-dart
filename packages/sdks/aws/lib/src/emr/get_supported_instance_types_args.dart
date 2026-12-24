// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_emr_get_supported_instance_types_get_supported_instance_types_args_doc}
/// Arguments for getSupportedInstanceTypes.
/// {@endtemplate}
/// {@macro pulumi_emr_get_supported_instance_types_get_supported_instance_types_args_doc}
class const GetSupportedInstanceTypesArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Amazon EMR release label. For more information about Amazon EMR releases and their included application versions and features, see the [Amazon EMR Release Guide](https://docs.aws.amazon.com/emr/latest/ReleaseGuide/emr-release-components.html).
  required final pulumi.Input<String> releaseLabel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': ?region, 'releaseLabel': releaseLabel};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      releaseLabel: pulumi.decodeInput(
        map['releaseLabel'],
        pulumi.decodeString,
      ),
    );
  }
}
