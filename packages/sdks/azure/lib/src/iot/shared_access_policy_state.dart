// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SharedAccessPolicy resources.
class const SharedAccessPolicyState({
  /// Adds `DeviceConnect` permission to this Shared Access Account. It allows sending and receiving on the device-side endpoints.
  ///
  /// &gt; **Note:** At least one of `registryRead`, `registryWrite`, `serviceConnect`, `deviceConnect` permissions must be set to `true`.
  final pulumi.Input<bool?>? deviceConnect,

  /// The name of the IoTHub to which this Shared Access Policy belongs. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? iothubName,

  /// Specifies the name of the IotHub Shared Access Policy resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The primary connection string of the Shared Access Policy.
  final pulumi.Input<String?>? primaryConnectionString,

  /// The primary key used to create the authentication token.
  final pulumi.Input<String?>? primaryKey,

  /// Adds `RegistryRead` permission to this Shared Access Account. It allows read access to the identity registry.
  final pulumi.Input<bool?>? registryRead,

  /// Adds `RegistryWrite` permission to this Shared Access Account. It allows write access to the identity registry.
  ///
  /// &gt; **Note:** When `registryWrite` is set to `true`, `registryRead` must also be set to true. This is a limitation of the Azure REST API
  final pulumi.Input<bool?>? registryWrite,

  /// The name of the resource group under which the IotHub Shared Access Policy resource has to be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The secondary connection string of the Shared Access Policy.
  final pulumi.Input<String?>? secondaryConnectionString,

  /// The secondary key used to create the authentication token.
  final pulumi.Input<String?>? secondaryKey,

  /// Adds `ServiceConnect` permission to this Shared Access Account. It allows sending and receiving on the cloud-side endpoints.
  final pulumi.Input<bool?>? serviceConnect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceConnect': ?deviceConnect,
      'iothubName': ?iothubName,
      'name': ?name,
      'primaryConnectionString': ?primaryConnectionString,
      'primaryKey': ?primaryKey,
      'registryRead': ?registryRead,
      'registryWrite': ?registryWrite,
      'resourceGroupName': ?resourceGroupName,
      'secondaryConnectionString': ?secondaryConnectionString,
      'secondaryKey': ?secondaryKey,
      'serviceConnect': ?serviceConnect,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceConnect: pulumi.decodeOptionalInput(
        map['deviceConnect'],
        pulumi.decodeBool,
      ),
      iothubName: pulumi.decodeOptionalInput(
        map['iothubName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primaryConnectionString: pulumi.decodeOptionalInput(
        map['primaryConnectionString'],
        pulumi.decodeString,
      ),
      primaryKey: pulumi.decodeOptionalInput(
        map['primaryKey'],
        pulumi.decodeString,
      ),
      registryRead: pulumi.decodeOptionalInput(
        map['registryRead'],
        pulumi.decodeBool,
      ),
      registryWrite: pulumi.decodeOptionalInput(
        map['registryWrite'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryConnectionString: pulumi.decodeOptionalInput(
        map['secondaryConnectionString'],
        pulumi.decodeString,
      ),
      secondaryKey: pulumi.decodeOptionalInput(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
      serviceConnect: pulumi.decodeOptionalInput(
        map['serviceConnect'],
        pulumi.decodeBool,
      ),
    );
  }
}
