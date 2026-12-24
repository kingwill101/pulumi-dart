// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Config of the AgriService resource instance.
class const AgriServiceConfigResponse({
  /// App service resource Id.
  required final pulumi.Input<String> appServiceResourceId,

  /// Cosmos Db resource Id.
  required final pulumi.Input<String> cosmosDbResourceId,

  /// Instance URI of the AgriService instance.
  required final pulumi.Input<String> instanceUri,

  /// Key vault resource Id.
  required final pulumi.Input<String> keyVaultResourceId,

  /// Redis cache resource Id.
  required final pulumi.Input<String> redisCacheResourceId,

  /// Storage account resource Id.
  required final pulumi.Input<String> storageAccountResourceId,

  /// Version of AgriService instance.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServiceResourceId': appServiceResourceId,
      'cosmosDbResourceId': cosmosDbResourceId,
      'instanceUri': instanceUri,
      'keyVaultResourceId': keyVaultResourceId,
      'redisCacheResourceId': redisCacheResourceId,
      'storageAccountResourceId': storageAccountResourceId,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServiceResourceId: pulumi.decodeInput(
        map['appServiceResourceId'],
        pulumi.decodeString,
      ),
      cosmosDbResourceId: pulumi.decodeInput(
        map['cosmosDbResourceId'],
        pulumi.decodeString,
      ),
      instanceUri: pulumi.decodeInput(map['instanceUri'], pulumi.decodeString),
      keyVaultResourceId: pulumi.decodeInput(
        map['keyVaultResourceId'],
        pulumi.decodeString,
      ),
      redisCacheResourceId: pulumi.decodeInput(
        map['redisCacheResourceId'],
        pulumi.decodeString,
      ),
      storageAccountResourceId: pulumi.decodeInput(
        map['storageAccountResourceId'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
