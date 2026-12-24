// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_attribute.dart';

/// {@template pulumi_apigee_v1_developer_args_doc}
/// The set of arguments for Developer.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_developer_args_doc}
class const DeveloperArgs({
  /// Access type.
  final pulumi.Input<String?>? accessType,

  /// Developer app family.
  final pulumi.Input<String?>? appFamily,

  /// List of apps associated with the developer.
  final pulumi.Input<List<String>?>? apps,

  /// Optional. Developer attributes (name/value pairs). The custom attribute limit is 18.
  final pulumi.Input<List<GoogleCloudApigeeV1Attribute>?>? attributes,

  /// List of companies associated with the developer.
  final pulumi.Input<List<String>?>? companies,

  /// ID of the developer. **Note**: IDs are generated internally by Apigee and are not guaranteed to stay the same over time.
  final pulumi.Input<String?>? developerId,

  /// Email address of the developer. This value is used to uniquely identify the developer in Apigee hybrid. Note that the email address has to be in lowercase only.
  required final pulumi.Input<String> email,

  /// First name of the developer.
  required final pulumi.Input<String> firstName,

  /// Last name of the developer.
  required final pulumi.Input<String> lastName,
  required final pulumi.Input<String> organizationId,

  /// User name of the developer. Not used by Apigee hybrid.
  required final pulumi.Input<String> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessType': ?accessType,
      'appFamily': ?appFamily,
      'apps': ?apps,
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudApigeeV1Attribute>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1Attribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'companies': ?companies,
      'developerId': ?developerId,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'organizationId': organizationId,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessType: pulumi.decodeOptionalInput(
        map['accessType'],
        pulumi.decodeString,
      ),
      appFamily: pulumi.decodeOptionalInput(
        map['appFamily'],
        pulumi.decodeString,
      ),
      apps: pulumi.decodeOptionalInput(
        map['apps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1Attribute.fromMap,
        ),
      ),
      companies: pulumi.decodeOptionalInput(
        map['companies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      developerId: pulumi.decodeOptionalInput(
        map['developerId'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      firstName: pulumi.decodeInput(map['firstName'], pulumi.decodeString),
      lastName: pulumi.decodeInput(map['lastName'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeInput(map['userName'], pulumi.decodeString),
    );
  }
}
