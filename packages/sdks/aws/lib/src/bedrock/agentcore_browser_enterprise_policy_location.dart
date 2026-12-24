// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_browser_enterprise_policy_location_s3.dart';

class const AgentcoreBrowserEnterprisePolicyLocation({
  /// S3 location of the enterprise policy file. See `s3` below.
  final pulumi.Input<AgentcoreBrowserEnterprisePolicyLocationS3?>? s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreBrowserEnterprisePolicyLocationS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        AgentcoreBrowserEnterprisePolicyLocationS3.fromMap,
      ),
    );
  }
}
