// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_identity_source.dart';
import 'application_timeouts.dart';

/// Input properties used for looking up and filtering Application resources.
class const ApplicationState({
  /// ARN of the Application. Used as the resource ID.
  final pulumi.Input<String?>? arn,

  /// Identity source for the application. Forces replacement when changed. See `identitySource` Block below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<ApplicationIdentitySource?>? identitySource,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the Application. If configured with a provider `defaultTags` configuration block, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the Application, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Internal tenant identifier returned by the service.
  final pulumi.Input<String?>? tenantId,
  final pulumi.Input<ApplicationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'identitySource':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationIdentitySource,
            Map<String, dynamic>
          >(identitySource, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'tenantId': ?tenantId,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      identitySource: pulumi.decodeOptionalObjectInput(
        map['identitySource'],
        ApplicationIdentitySource.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ApplicationTimeouts.fromMap,
      ),
    );
  }
}
