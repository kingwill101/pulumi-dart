// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trust_store.dart';

/// {@template pulumi_certificatemanager_v1_trust_config_args_doc}
/// The set of arguments for TrustConfig.
/// {@endtemplate}
/// {@macro pulumi_certificatemanager_v1_trust_config_args_doc}
class const TrustConfigArgs({
  /// One or more paragraphs of text description of a TrustConfig.
  final pulumi.Input<String?>? description,

  /// This checksum is computed by the server based on the value of other fields, and may be sent on update and delete requests to ensure the client has an up-to-date value before proceeding.
  final pulumi.Input<String?>? etag,

  /// Set of labels associated with a TrustConfig.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// A user-defined name of the trust config. TrustConfig names must be unique globally and match pattern `projects/*/locations/*/trustConfigs/*`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Required. A user-provided name of the TrustConfig. Must match the regexp `[a-z0-9-]{1,63}`.
  required final pulumi.Input<String> trustConfigId,

  /// Set of trust stores to perform validation against. This field is supported when TrustConfig is configured with Load Balancers, currently not supported for SPIFFE certificate validation. Only one TrustStore specified is currently allowed.
  final pulumi.Input<List<TrustStore>?>? trustStores,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'etag': ?etag,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'trustConfigId': trustConfigId,
      'trustStores':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrustStore>,
            List<Map<String, dynamic>>
          >(
            trustStores,
            (value) =>
                pulumi.Input.encodeList<TrustStore, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      trustConfigId: pulumi.decodeInput(
        map['trustConfigId'],
        pulumi.decodeString,
      ),
      trustStores: pulumi.decodeOptionalInput(
        map['trustStores'],
        (value) => pulumi.decodeObjectList(value, TrustStore.fromMap),
      ),
    );
  }
}
