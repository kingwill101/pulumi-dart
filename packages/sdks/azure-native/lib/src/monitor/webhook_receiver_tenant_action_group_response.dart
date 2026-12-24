// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A webhook receiver.
class WebhookReceiverTenantActionGroupResponse {
  /// Indicates the identifier uri for aad auth.
  final pulumi.Input<String?>? identifierUri;

  /// The name of the webhook receiver. Names must be unique across all receivers within a tenant action group.
  final pulumi.Input<String> name;

  /// Indicates the webhook app object Id for aad auth.
  final pulumi.Input<String?>? objectId;

  /// The URI where webhooks should be sent.
  final pulumi.Input<String> serviceUri;

  /// Indicates the tenant id for aad auth.
  final pulumi.Input<String?>? tenantId;

  /// Indicates whether or not use AAD authentication.
  final pulumi.Input<bool?>? useAadAuth;

  /// Indicates whether to use common alert schema.
  final pulumi.Input<bool?>? useCommonAlertSchema;

  /// Creates a new [WebhookReceiverTenantActionGroupResponse].
  /// [identifierUri] Indicates the identifier uri for aad auth.
  /// [name] The name of the webhook receiver. Names must be unique across all receivers within a tenant action group.
  /// [objectId] Indicates the webhook app object Id for aad auth.
  /// [serviceUri] The URI where webhooks should be sent.
  /// [tenantId] Indicates the tenant id for aad auth.
  /// [useAadAuth] Indicates whether or not use AAD authentication.
  /// [useCommonAlertSchema] Indicates whether to use common alert schema.
  new({
    this.identifierUri,
    required this.name,
    this.objectId,
    required this.serviceUri,
    this.tenantId,
    pulumi.Input<bool?>? useAadAuth,
    pulumi.Input<bool?>? useCommonAlertSchema,
  }) : useAadAuth = useAadAuth ?? pulumi.Input.fromValue(false),
       useCommonAlertSchema =
           useCommonAlertSchema ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identifierUri': ?identifierUri,
      'name': name,
      'objectId': ?objectId,
      'serviceUri': serviceUri,
      'tenantId': ?tenantId,
      'useAadAuth': ?useAadAuth,
      'useCommonAlertSchema': ?useCommonAlertSchema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifierUri: pulumi.decodeOptionalInput(
        map['identifierUri'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      serviceUri: pulumi.decodeInput(map['serviceUri'], pulumi.decodeString),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      useAadAuth: pulumi.decodeOptionalInput(
        map['useAadAuth'],
        pulumi.decodeBool,
      ),
      useCommonAlertSchema: pulumi.decodeOptionalInput(
        map['useCommonAlertSchema'],
        pulumi.decodeBool,
      ),
    );
  }
}
