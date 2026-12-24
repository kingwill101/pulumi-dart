// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distributed_nodes_info.dart';
import 'inquiry_info.dart';

/// Extended information of the container.
class const AzureWorkloadContainerExtendedInfo({
  /// Host Os Name in case of Stand Alone and Cluster Name in case of distributed container.
  final pulumi.Input<String?>? hostServerName,

  /// Inquiry Status for the container.
  final pulumi.Input<InquiryInfo?>? inquiryInfo,

  /// List of the nodes in case of distributed container.
  final pulumi.Input<List<DistributedNodesInfo>?>? nodesList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostServerName': ?hostServerName,
      'inquiryInfo':
          ?pulumi.Input.mapOptionalInputValue<
            InquiryInfo,
            Map<String, dynamic>
          >(inquiryInfo, (value) => value.toMap()),
      'nodesList':
          ?pulumi.Input.mapOptionalInputValue<
            List<DistributedNodesInfo>,
            List<Map<String, dynamic>>
          >(
            nodesList,
            (value) =>
                pulumi.Input.encodeList<
                  DistributedNodesInfo,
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
        InquiryInfo.fromMap,
      ),
      nodesList: pulumi.decodeOptionalInput(
        map['nodesList'],
        (value) => pulumi.decodeObjectList(value, DistributedNodesInfo.fromMap),
      ),
    );
  }
}
