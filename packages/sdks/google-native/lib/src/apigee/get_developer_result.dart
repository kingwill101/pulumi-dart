// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_attribute_response.dart';

/// Result data returned by getDeveloper.
class const GetDeveloperResult({
  /// Access type.
  final String? accessType,

  /// Developer app family.
  final String? appFamily,

  /// List of apps associated with the developer.
  final List<String>? apps,

  /// Optional. Developer attributes (name/value pairs). The custom attribute limit is 18.
  final List<GoogleCloudApigeeV1AttributeResponse>? attributes,

  /// List of companies associated with the developer.
  final List<String>? companies,

  /// Time at which the developer was created in milliseconds since epoch.
  final String? createdAt,

  /// ID of the developer. **Note**: IDs are generated internally by Apigee and are not guaranteed to stay the same over time.
  final String? developerId,

  /// Email address of the developer. This value is used to uniquely identify the developer in Apigee hybrid. Note that the email address has to be in lowercase only.
  final String? email,

  /// First name of the developer.
  final String? firstName,

  /// Time at which the developer was last modified in milliseconds since epoch.
  final String? lastModifiedAt,

  /// Last name of the developer.
  final String? lastName,

  /// Name of the Apigee organization in which the developer resides.
  final String? organizationName,

  /// Status of the developer. Valid values are `active` and `inactive`.
  final String? status,

  /// User name of the developer. Not used by Apigee hybrid.
  final String? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessType': ?accessType,
      'appFamily': ?appFamily,
      'apps': ?apps,
      'attributes': ?switch (attributes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudApigeeV1AttributeResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'companies': ?companies,
      'createdAt': ?createdAt,
      'developerId': ?developerId,
      'email': ?email,
      'firstName': ?firstName,
      'lastModifiedAt': ?lastModifiedAt,
      'lastName': ?lastName,
      'organizationName': ?organizationName,
      'status': ?status,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessType: pulumi.decodeOptional(map['accessType'], pulumi.decodeString),
      appFamily: pulumi.decodeOptional(map['appFamily'], pulumi.decodeString),
      apps: pulumi.decodeOptional(
        map['apps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      attributes: pulumi.decodeOptional(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1AttributeResponse.fromMap,
        ),
      ),
      companies: pulumi.decodeOptional(
        map['companies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      developerId: pulumi.decodeOptional(
        map['developerId'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      firstName: pulumi.decodeOptional(map['firstName'], pulumi.decodeString),
      lastModifiedAt: pulumi.decodeOptional(
        map['lastModifiedAt'],
        pulumi.decodeString,
      ),
      lastName: pulumi.decodeOptional(map['lastName'], pulumi.decodeString),
      organizationName: pulumi.decodeOptional(
        map['organizationName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      userName: pulumi.decodeOptional(map['userName'], pulumi.decodeString),
    );
  }
}
