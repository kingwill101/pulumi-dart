// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEndpointPostgresSetting({
  required final pulumi.Input<String> afterConnectScript,
  required final pulumi.Input<String> authenticationMethod,
  required final pulumi.Input<String> babelfishDatabaseName,
  required final pulumi.Input<bool> captureDdls,
  required final pulumi.Input<String> databaseMode,
  required final pulumi.Input<String> ddlArtifactsSchema,
  required final pulumi.Input<int> executeTimeout,
  required final pulumi.Input<bool> failTasksOnLobTruncation,
  required final pulumi.Input<bool> heartbeatEnable,
  required final pulumi.Input<int> heartbeatFrequency,
  required final pulumi.Input<String> heartbeatSchema,
  required final pulumi.Input<bool> mapBooleanAsBoolean,
  required final pulumi.Input<bool> mapJsonbAsClob,
  required final pulumi.Input<String> mapLongVarcharAs,
  required final pulumi.Input<int> maxFileSize,
  required final pulumi.Input<String> pluginName,
  required final pulumi.Input<String> serviceAccessRoleArn,
  required final pulumi.Input<String> slotName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'afterConnectScript': afterConnectScript,
      'authenticationMethod': authenticationMethod,
      'babelfishDatabaseName': babelfishDatabaseName,
      'captureDdls': captureDdls,
      'databaseMode': databaseMode,
      'ddlArtifactsSchema': ddlArtifactsSchema,
      'executeTimeout': executeTimeout,
      'failTasksOnLobTruncation': failTasksOnLobTruncation,
      'heartbeatEnable': heartbeatEnable,
      'heartbeatFrequency': heartbeatFrequency,
      'heartbeatSchema': heartbeatSchema,
      'mapBooleanAsBoolean': mapBooleanAsBoolean,
      'mapJsonbAsClob': mapJsonbAsClob,
      'mapLongVarcharAs': mapLongVarcharAs,
      'maxFileSize': maxFileSize,
      'pluginName': pluginName,
      'serviceAccessRoleArn': serviceAccessRoleArn,
      'slotName': slotName,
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
      babelfishDatabaseName: pulumi.decodeInput(
        map['babelfishDatabaseName'],
        pulumi.decodeString,
      ),
      captureDdls: pulumi.decodeInput(map['captureDdls'], pulumi.decodeBool),
      databaseMode: pulumi.decodeInput(
        map['databaseMode'],
        pulumi.decodeString,
      ),
      ddlArtifactsSchema: pulumi.decodeInput(
        map['ddlArtifactsSchema'],
        pulumi.decodeString,
      ),
      executeTimeout: pulumi.decodeInput(
        map['executeTimeout'],
        pulumi.decodeInt,
      ),
      failTasksOnLobTruncation: pulumi.decodeInput(
        map['failTasksOnLobTruncation'],
        pulumi.decodeBool,
      ),
      heartbeatEnable: pulumi.decodeInput(
        map['heartbeatEnable'],
        pulumi.decodeBool,
      ),
      heartbeatFrequency: pulumi.decodeInput(
        map['heartbeatFrequency'],
        pulumi.decodeInt,
      ),
      heartbeatSchema: pulumi.decodeInput(
        map['heartbeatSchema'],
        pulumi.decodeString,
      ),
      mapBooleanAsBoolean: pulumi.decodeInput(
        map['mapBooleanAsBoolean'],
        pulumi.decodeBool,
      ),
      mapJsonbAsClob: pulumi.decodeInput(
        map['mapJsonbAsClob'],
        pulumi.decodeBool,
      ),
      mapLongVarcharAs: pulumi.decodeInput(
        map['mapLongVarcharAs'],
        pulumi.decodeString,
      ),
      maxFileSize: pulumi.decodeInput(map['maxFileSize'], pulumi.decodeInt),
      pluginName: pulumi.decodeInput(map['pluginName'], pulumi.decodeString),
      serviceAccessRoleArn: pulumi.decodeInput(
        map['serviceAccessRoleArn'],
        pulumi.decodeString,
      ),
      slotName: pulumi.decodeInput(map['slotName'], pulumi.decodeString),
    );
  }
}
