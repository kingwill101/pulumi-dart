// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'developer_app_attribute.dart';
import 'developer_app_credential.dart';

/// Input properties used for looking up and filtering DeveloperApp resources.
class const DeveloperAppState({
  /// List of API products associated with the developer app.
  final pulumi.Input<List<String>?>? apiProducts,

  /// Developer app family.
  final pulumi.Input<String?>? appFamily,

  /// ID of the developer app. This ID is not user specified but is
  /// automatically generated on app creation. appId is a UUID.
  final pulumi.Input<String?>? appId,

  /// Developer attributes (name/value pairs). The custom attribute limit is 18.
  /// Structure is documented below.
  final pulumi.Input<List<DeveloperAppAttribute>?>? attributes,

  /// Callback URL used by OAuth 2.0 authorization servers to communicate
  /// authorization codes back to developer apps.
  final pulumi.Input<String?>? callbackUrl,

  /// Optionally specify a static consumer key for the developer app's credential.
  /// If not set, the API auto-generates a key. The consumer key must be unique
  /// across all developer apps in an organization. Changing this field forces the
  /// resource to be recreated.
  /// This is a write-only input used at create time: the provider creates the
  /// credential with this key via the keys API and removes the auto-generated
  /// one. The effective key is exposed in the `credentials` output.
  final pulumi.Input<String?>? consumerKey,

  /// Optionally specify a static consumer secret for the developer app's
  /// credential. Required if `consumerKey` is specified. If not set, the API
  /// auto-generates a secret. Changing this field forces the resource to be
  /// recreated.
  /// This is a write-only input used at create time; the effective secret is
  /// exposed in the `credentials` output.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? consumerSecret,

  /// Time at which the developer was created in milliseconds since epoch.
  final pulumi.Input<String?>? createdAt,

  /// Output only. Set of credentials for the developer app consisting of
  /// the consumer key/secret pairs associated with the API products.
  /// Structure is documented below.
  final pulumi.Input<List<DeveloperAppCredential>?>? credentials,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Email address of the developer.
  /// This value is used to uniquely identify the developer in Apigee hybrid.
  /// Note that the email address has to be in lowercase only.
  final pulumi.Input<String?>? developerEmail,

  /// ID of the developer.
  final pulumi.Input<String?>? developerId,

  /// Expiration time, in milliseconds, for the consumer key that is generated
  /// for the developer app. If not set or left to the default value of -1,
  /// the API key never expires. The expiration time can't be updated after it is set.
  final pulumi.Input<String?>? keyExpiresIn,

  /// Time at which the developer was last modified in milliseconds since epoch.
  final pulumi.Input<String?>? lastModifiedAt,

  /// Name of the developer app.
  final pulumi.Input<String?>? name,

  /// The Apigee Organization associated with the Apigee instance,
  /// in the format `organizations/{{org_name}}`.
  final pulumi.Input<String?>? orgId,

  /// Scopes to apply to the developer app.
  /// The specified scopes must already exist for the API product that
  /// you associate with the developer app.
  final pulumi.Input<List<String>?>? scopes,

  /// Status of the credential. Valid values include approved or revoked.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiProducts': ?apiProducts,
      'appFamily': ?appFamily,
      'appId': ?appId,
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeveloperAppAttribute>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  DeveloperAppAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'callbackUrl': ?callbackUrl,
      'consumerKey': ?consumerKey,
      'consumerSecret': ?consumerSecret,
      'createdAt': ?createdAt,
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeveloperAppCredential>,
            List<Map<String, dynamic>>
          >(
            credentials,
            (value) =>
                pulumi.Input.encodeList<
                  DeveloperAppCredential,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deletionPolicy': ?deletionPolicy,
      'developerEmail': ?developerEmail,
      'developerId': ?developerId,
      'keyExpiresIn': ?keyExpiresIn,
      'lastModifiedAt': ?lastModifiedAt,
      'name': ?name,
      'orgId': ?orgId,
      'scopes': ?scopes,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiProducts: pulumi.decodeOptionalInput(
        map['apiProducts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      appFamily: pulumi.decodeOptionalInput(
        map['appFamily'],
        pulumi.decodeString,
      ),
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) =>
            pulumi.decodeObjectList(value, DeveloperAppAttribute.fromMap),
      ),
      callbackUrl: pulumi.decodeOptionalInput(
        map['callbackUrl'],
        pulumi.decodeString,
      ),
      consumerKey: pulumi.decodeOptionalInput(
        map['consumerKey'],
        pulumi.decodeString,
      ),
      consumerSecret: pulumi.decodeOptionalInput(
        map['consumerSecret'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      credentials: pulumi.decodeOptionalInput(
        map['credentials'],
        (value) =>
            pulumi.decodeObjectList(value, DeveloperAppCredential.fromMap),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      developerEmail: pulumi.decodeOptionalInput(
        map['developerEmail'],
        pulumi.decodeString,
      ),
      developerId: pulumi.decodeOptionalInput(
        map['developerId'],
        pulumi.decodeString,
      ),
      keyExpiresIn: pulumi.decodeOptionalInput(
        map['keyExpiresIn'],
        pulumi.decodeString,
      ),
      lastModifiedAt: pulumi.decodeOptionalInput(
        map['lastModifiedAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      orgId: pulumi.decodeOptionalInput(map['orgId'], pulumi.decodeString),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
