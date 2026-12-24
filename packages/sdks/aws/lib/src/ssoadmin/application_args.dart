// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_portal_options.dart';

/// {@template pulumi_ssoadmin_application_application_args_doc}
/// The set of arguments for Application.
/// {@endtemplate}
/// {@macro pulumi_ssoadmin_application_application_args_doc}
class const ApplicationArgs({
  /// ARN of the application provider.
  required final pulumi.Input<String> applicationProviderArn,

  /// A unique, case-sensitive ID that you provide to ensure the idempotency of the request. AWS generates a random value when not provided.
  final pulumi.Input<String?>? clientToken,

  /// Description of the application.
  final pulumi.Input<String?>? description,

  /// ARN of the instance of IAM Identity Center.
  required final pulumi.Input<String> instanceArn,

  /// Name of the application.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Options for the portal associated with an application. See `portalOptions` below.
  final pulumi.Input<ApplicationPortalOptions?>? portalOptions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of the application. Valid values are `ENABLED` and `DISABLED`.
  final pulumi.Input<String?>? status,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationProviderArn': applicationProviderArn,
      'clientToken': ?clientToken,
      'description': ?description,
      'instanceArn': instanceArn,
      'name': ?name,
      'portalOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationPortalOptions,
            Map<String, dynamic>
          >(portalOptions, (value) => value.toMap()),
      'region': ?region,
      'status': ?status,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationProviderArn: pulumi.decodeInput(
        map['applicationProviderArn'],
        pulumi.decodeString,
      ),
      clientToken: pulumi.decodeOptionalInput(
        map['clientToken'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      instanceArn: pulumi.decodeInput(map['instanceArn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      portalOptions: pulumi.decodeOptionalObjectInput(
        map['portalOptions'],
        ApplicationPortalOptions.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
