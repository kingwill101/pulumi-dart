// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arm_resource_id_response.dart';

class const SystemCreatedAcrAccountResponse({
  /// Name of the ACR account
  final pulumi.Input<String?>? acrAccountName,

  /// SKU of the ACR account
  final pulumi.Input<String?>? acrAccountSku,

  /// This is populated once the ACR account is created.
  final pulumi.Input<ArmResourceIdResponse?>? armResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acrAccountName': ?acrAccountName,
      'acrAccountSku': ?acrAccountSku,
      'armResourceId':
          ?pulumi.Input.mapOptionalInputValue<
            ArmResourceIdResponse,
            Map<String, dynamic>
          >(armResourceId, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acrAccountName: pulumi.decodeOptionalInput(
        map['acrAccountName'],
        pulumi.decodeString,
      ),
      acrAccountSku: pulumi.decodeOptionalInput(
        map['acrAccountSku'],
        pulumi.decodeString,
      ),
      armResourceId: pulumi.decodeOptionalObjectInput(
        map['armResourceId'],
        ArmResourceIdResponse.fromMap,
      ),
    );
  }
}
