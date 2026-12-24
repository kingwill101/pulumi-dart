// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'developer_app_credential_api_product.dart';
import 'developer_app_credential_attribute.dart';

class const DeveloperAppCredential({
  /// List of API products associated with the developer app.
  final pulumi.Input<List<DeveloperAppCredentialApiProduct>?>? apiProducts,

  /// Developer attributes (name/value pairs). The custom attribute limit is 18.
  /// Structure is documented below.
  final pulumi.Input<List<DeveloperAppCredentialAttribute>?>? attributes,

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

  /// (Output)
  /// Time the credential will expire in milliseconds since epoch.
  final pulumi.Input<String?>? expiresAt,

  /// (Output)
  /// Time the credential was issued in milliseconds since epoch.
  final pulumi.Input<String?>? issuedAt,

  /// Scopes to apply to the developer app.
  /// The specified scopes must already exist for the API product that
  /// you associate with the developer app.
  final pulumi.Input<List<String>?>? scopes,

  /// Status of the credential. Valid values include approved or revoked.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiProducts':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeveloperAppCredentialApiProduct>,
            List<Map<String, dynamic>>
          >(
            apiProducts,
            (value) =>
                pulumi.Input.encodeList<
                  DeveloperAppCredentialApiProduct,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeveloperAppCredentialAttribute>,
            List<Map<String, dynamic>>
          >(
            attributes,
            (value) =>
                pulumi.Input.encodeList<
                  DeveloperAppCredentialAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'consumerKey': ?consumerKey,
      'consumerSecret': ?consumerSecret,
      'expiresAt': ?expiresAt,
      'issuedAt': ?issuedAt,
      'scopes': ?scopes,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiProducts: pulumi.decodeOptionalInput(
        map['apiProducts'],
        (value) => pulumi.decodeObjectList(
          value,
          DeveloperAppCredentialApiProduct.fromMap,
        ),
      ),
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeObjectList(
          value,
          DeveloperAppCredentialAttribute.fromMap,
        ),
      ),
      consumerKey: pulumi.decodeOptionalInput(
        map['consumerKey'],
        pulumi.decodeString,
      ),
      consumerSecret: pulumi.decodeOptionalInput(
        map['consumerSecret'],
        pulumi.decodeString,
      ),
      expiresAt: pulumi.decodeOptionalInput(
        map['expiresAt'],
        pulumi.decodeString,
      ),
      issuedAt: pulumi.decodeOptionalInput(
        map['issuedAt'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
