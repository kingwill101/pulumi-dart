// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_portal_option.dart';

/// Result data returned by getApplication.
class const GetApplicationResult({
  /// AWS account ID.
  final String? applicationAccount,
  final String? applicationArn,

  /// ARN of the application provider.
  final String? applicationProviderArn,

  /// Description of the application.
  final String? description,

  /// ARN of the application.
  final String? id,

  /// ARN of the instance of IAM Identity Center.
  final String? instanceArn,

  /// Name of the application.
  final String? name,

  /// Options for the portal associated with an application. See `portalOptions` Block below.
  final List<GetApplicationPortalOption>? portalOptions,
  final String? region,

  /// Status of the application.
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationAccount': ?applicationAccount,
      'applicationArn': ?applicationArn,
      'applicationProviderArn': ?applicationProviderArn,
      'description': ?description,
      'id': ?id,
      'instanceArn': ?instanceArn,
      'name': ?name,
      'portalOptions': ?switch (portalOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApplicationPortalOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationAccount: pulumi.decodeOptional(
        map['applicationAccount'],
        pulumi.decodeString,
      ),
      applicationArn: pulumi.decodeOptional(
        map['applicationArn'],
        pulumi.decodeString,
      ),
      applicationProviderArn: pulumi.decodeOptional(
        map['applicationProviderArn'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceArn: pulumi.decodeOptional(
        map['instanceArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      portalOptions: pulumi.decodeOptional(
        map['portalOptions'],
        (value) =>
            pulumi.decodeObjectList(value, GetApplicationPortalOption.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
