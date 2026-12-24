// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_appversion_lifecycle.dart';

/// {@template pulumi_elasticbeanstalk_application_application_args_doc}
/// The set of arguments for Application.
/// {@endtemplate}
/// {@macro pulumi_elasticbeanstalk_application_application_args_doc}
class const ApplicationArgs({
  final pulumi.Input<ApplicationAppversionLifecycle?>? appversionLifecycle,

  /// Short description of the application
  final pulumi.Input<String?>? description,

  /// The name of the application, must be unique within your account
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of tags for the Elastic Beanstalk Application. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appversionLifecycle':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationAppversionLifecycle,
            Map<String, dynamic>
          >(appversionLifecycle, (value) => value.toMap()),
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appversionLifecycle: pulumi.decodeOptionalObjectInput(
        map['appversionLifecycle'],
        ApplicationAppversionLifecycle.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
