// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'l2_network_attachment_configuration.dart';
import 'l3_network_attachment_configuration.dart';
import 'trunked_network_attachment_configuration.dart';

class const AttachedNetworkConfiguration({
  /// The list of Layer 2 Networks and related configuration for attachment.
  final pulumi.Input<List<L2NetworkAttachmentConfiguration>?>? l2Networks,

  /// The list of Layer 3 Networks and related configuration for attachment.
  final pulumi.Input<List<L3NetworkAttachmentConfiguration>?>? l3Networks,

  /// The list of Trunked Networks and related configuration for attachment.
  final pulumi.Input<List<TrunkedNetworkAttachmentConfiguration>?>?
  trunkedNetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'l2Networks':
          ?pulumi.Input.mapOptionalInputValue<
            List<L2NetworkAttachmentConfiguration>,
            List<Map<String, dynamic>>
          >(
            l2Networks,
            (value) =>
                pulumi.Input.encodeList<
                  L2NetworkAttachmentConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'l3Networks':
          ?pulumi.Input.mapOptionalInputValue<
            List<L3NetworkAttachmentConfiguration>,
            List<Map<String, dynamic>>
          >(
            l3Networks,
            (value) =>
                pulumi.Input.encodeList<
                  L3NetworkAttachmentConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trunkedNetworks':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrunkedNetworkAttachmentConfiguration>,
            List<Map<String, dynamic>>
          >(
            trunkedNetworks,
            (value) =>
                pulumi.Input.encodeList<
                  TrunkedNetworkAttachmentConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      l2Networks: pulumi.decodeOptionalInput(
        map['l2Networks'],
        (value) => pulumi.decodeObjectList(
          value,
          L2NetworkAttachmentConfiguration.fromMap,
        ),
      ),
      l3Networks: pulumi.decodeOptionalInput(
        map['l3Networks'],
        (value) => pulumi.decodeObjectList(
          value,
          L3NetworkAttachmentConfiguration.fromMap,
        ),
      ),
      trunkedNetworks: pulumi.decodeOptionalInput(
        map['trunkedNetworks'],
        (value) => pulumi.decodeObjectList(
          value,
          TrunkedNetworkAttachmentConfiguration.fromMap,
        ),
      ),
    );
  }
}
