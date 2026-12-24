// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'device_class_configuration_patch_resource_k8s_io_v1beta1.dart';
import 'device_selector_patch_resource_k8s_io_v1beta1.dart';

/// DeviceClassSpec is used in a [DeviceClass] to define what can be allocated and how to configure it.
class const DeviceClassSpecPatchResourceK8sIoV1beta1({
  /// Config defines configuration parameters that apply to each device that is claimed via this class. Some classses may potentially be satisfied by multiple drivers, so each instance of a vendor configuration applies to exactly one driver.
  ///
  /// They are passed to the driver, but are not considered while allocating the claim.
  final pulumi.Input<List<DeviceClassConfigurationPatchResourceK8sIoV1beta1>?>?
  config,

  /// ExtendedResourceName is the extended resource name for the devices of this class. The devices of this class can be used to satisfy a pod's extended resource requests. It has the same format as the name of a pod's extended resource. It should be unique among all the device classes in a cluster. If two device classes have the same name, then the class created later is picked to satisfy a pod's extended resource requests. If two classes are created at the same time, then the name of the class lexicographically sorted first is picked.
  final pulumi.Input<String?>? extendedResourceName,

  /// Each selector must be satisfied by a device which is claimed via this class.
  final pulumi.Input<List<DeviceSelectorPatchResourceK8sIoV1beta1>?>? selectors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeviceClassConfigurationPatchResourceK8sIoV1beta1>,
            List<Map<String, dynamic>>
          >(
            config,
            (value) =>
                pulumi.Input.encodeList<
                  DeviceClassConfigurationPatchResourceK8sIoV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extendedResourceName': ?extendedResourceName,
      'selectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeviceSelectorPatchResourceK8sIoV1beta1>,
            List<Map<String, dynamic>>
          >(
            selectors,
            (value) =>
                pulumi.Input.encodeList<
                  DeviceSelectorPatchResourceK8sIoV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeOptionalInput(
        map['config'],
        (value) => pulumi.decodeObjectList(
          value,
          DeviceClassConfigurationPatchResourceK8sIoV1beta1.fromMap,
        ),
      ),
      extendedResourceName: pulumi.decodeOptionalInput(
        map['extendedResourceName'],
        pulumi.decodeString,
      ),
      selectors: pulumi.decodeOptionalInput(
        map['selectors'],
        (value) => pulumi.decodeObjectList(
          value,
          DeviceSelectorPatchResourceK8sIoV1beta1.fromMap,
        ),
      ),
    );
  }
}
