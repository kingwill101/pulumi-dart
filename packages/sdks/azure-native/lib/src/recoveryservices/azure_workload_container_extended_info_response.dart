// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distributed_nodes_info_response.dart';
import 'inquiry_info_response.dart';

/// Extended information of the container.
class const AzureWorkloadContainerExtendedInfoResponse({
  /// Host Os Name in case of Stand Alone and Cluster Name in case of distributed container.
  final pulumi.Input<String?>? hostServerName,

  /// Inquiry Status for the container.
  final pulumi.Input<InquiryInfoResponse?>? inquiryInfo,

  /// List of the nodes in case of distributed container.
  final pulumi.Input<List<DistributedNodesInfoResponse>?>? nodesList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostServerName': ?hostServerName,
      'inquiryInfo':
          ?pulumi.Input.mapOptionalInputValue<
            InquiryInfoResponse,
            Map<String, dynamic>
          >(inquiryInfo, (value) => value.toMap()),
      'nodesList':
          ?pulumi.Input.mapOptionalInputValue<
            List<DistributedNodesInfoResponse>,
            List<Map<String, dynamic>>
          >(
            nodesList,
            (value) =>
                pulumi.Input.encodeList<
                  DistributedNodesInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostServerName: pulumi.decodeOptionalInput(
        map['hostServerName'],
        pulumi.decodeString,
      ),
      inquiryInfo: pulumi.decodeOptionalObjectInput(
        map['inquiryInfo'],
        InquiryInfoResponse.fromMap,
      ),
      nodesList: pulumi.decodeOptionalInput(
        map['nodesList'],
        (value) => pulumi.decodeObjectList(
          value,
          DistributedNodesInfoResponse.fromMap,
        ),
      ),
    );
  }
}
