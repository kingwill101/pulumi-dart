// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkspaceNetworkAccessControl({
  /// An array of prefix list IDs.
  required final pulumi.Input<List<String>> prefixListIds,

  /// An array of Amazon VPC endpoint IDs for the workspace. The only VPC endpoints that can be specified here are interface VPC endpoints for Grafana workspaces (using the com.amazonaws.[region].grafana-workspace service endpoint). Other VPC endpoints will be ignored.
  required final pulumi.Input<List<String>> vpceIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prefixListIds': prefixListIds,
      'vpceIds': vpceIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prefixListIds: pulumi.decodeInput(
        map['prefixListIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpceIds: pulumi.decodeInput(
        map['vpceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
