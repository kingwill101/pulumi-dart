// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_attachment_connection_preference_compute_beta.dart';

/// {@template pulumi_compute_beta_network_attachment_compute_beta_args_doc}
/// The set of arguments for NetworkAttachment.
/// {@endtemplate}
/// {@macro pulumi_compute_beta_network_attachment_compute_beta_args_doc}
class const NetworkAttachmentComputeBetaArgs({
  final pulumi.Input<NetworkAttachmentConnectionPreferenceComputeBeta?>?
  connectionPreference,

  /// An optional description of this resource. Provide this property when you create the resource.
  final pulumi.Input<String?>? description,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// Projects that are allowed to connect to this network attachment. The project can be specified using its id or number.
  final pulumi.Input<List<String>?>? producerAcceptLists,

  /// Projects that are not allowed to connect to this network attachment. The project can be specified using its id or number.
  final pulumi.Input<List<String>?>? producerRejectLists,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> region,

  /// An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported ( 00000000-0000-0000-0000-000000000000). end_interface: MixerMutationRequestBuilder
  final pulumi.Input<String?>? requestId,

  /// An array of URLs where each entry is the URL of a subnet provided by the service consumer to use for endpoints in the producers that connect to this network attachment.
  final pulumi.Input<List<String>?>? subnetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionPreference':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkAttachmentConnectionPreferenceComputeBeta,
            String
          >(connectionPreference, (value) => value.wireValue),
      'description': ?description,
      'name': ?name,
      'producerAcceptLists': ?producerAcceptLists,
      'producerRejectLists': ?producerRejectLists,
      'project': ?project,
      'region': region,
      'requestId': ?requestId,
      'subnetworks': ?subnetworks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionPreference: pulumi.decodeEnumOptionalInput(
        map['connectionPreference'],
        NetworkAttachmentConnectionPreferenceComputeBeta.fromValue,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      producerAcceptLists: pulumi.decodeOptionalInput(
        map['producerAcceptLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      producerRejectLists: pulumi.decodeOptionalInput(
        map['producerRejectLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      subnetworks: pulumi.decodeOptionalInput(
        map['subnetworks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
