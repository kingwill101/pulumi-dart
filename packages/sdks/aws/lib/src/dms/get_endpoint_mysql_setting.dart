// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEndpointMysqlSetting({
  required final pulumi.Input<String> afterConnectScript,
  required final pulumi.Input<String> authenticationMethod,
  required final pulumi.Input<bool> cleanSourceMetadataOnMismatch,
  required final pulumi.Input<int> eventsPollInterval,
  required final pulumi.Input<int> executeTimeout,
  required final pulumi.Input<int> maxFileSize,
  required final pulumi.Input<int> parallelLoadThreads,
  required final pulumi.Input<String> serverTimezone,
  required final pulumi.Input<String> serviceAccessRoleArn,
  required final pulumi.Input<String> targetDbType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'afterConnectScript': afterConnectScript,
      'authenticationMethod': authenticationMethod,
      'cleanSourceMetadataOnMismatch': cleanSourceMetadataOnMismatch,
      'eventsPollInterval': eventsPollInterval,
      'executeTimeout': executeTimeout,
      'maxFileSize': maxFileSize,
      'parallelLoadThreads': parallelLoadThreads,
      'serverTimezone': serverTimezone,
      'serviceAccessRoleArn': serviceAccessRoleArn,
      'targetDbType': targetDbType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      afterConnectScript: pulumi.decodeInput(
        map['afterConnectScript'],
        pulumi.decodeString,
      ),
      authenticationMethod: pulumi.decodeInput(
        map['authenticationMethod'],
        pulumi.decodeString,
      ),
      cleanSourceMetadataOnMismatch: pulumi.decodeInput(
        map['cleanSourceMetadataOnMismatch'],
        pulumi.decodeBool,
      ),
      eventsPollInterval: pulumi.decodeInput(
        map['eventsPollInterval'],
        pulumi.decodeInt,
      ),
      executeTimeout: pulumi.decodeInput(
        map['executeTimeout'],
        pulumi.decodeInt,
      ),
      maxFileSize: pulumi.decodeInput(map['maxFileSize'], pulumi.decodeInt),
      parallelLoadThreads: pulumi.decodeInput(
        map['parallelLoadThreads'],
        pulumi.decodeInt,
      ),
      serverTimezone: pulumi.decodeInput(
        map['serverTimezone'],
        pulumi.decodeString,
      ),
      serviceAccessRoleArn: pulumi.decodeInput(
        map['serviceAccessRoleArn'],
        pulumi.decodeString,
      ),
      targetDbType: pulumi.decodeInput(
        map['targetDbType'],
        pulumi.decodeString,
      ),
    );
  }
}
