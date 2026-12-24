// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_log_source_source.dart';

/// Input properties used for looking up and filtering AwsLogSource resources.
class const AwsLogSourceState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Specify the natively-supported AWS service to add as a source in Security Lake.
  final pulumi.Input<AwsLogSourceSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            AwsLogSourceSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        AwsLogSourceSource.fromMap,
      ),
    );
  }
}
