// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_hostname_configuration_developer_portal.dart';
import 'service_hostname_configuration_management.dart';
import 'service_hostname_configuration_portal.dart';
import 'service_hostname_configuration_proxy.dart';
import 'service_hostname_configuration_scm.dart';

class const ServiceHostnameConfiguration({
  /// One or more `developerPortal` blocks as documented below.
  final pulumi.Input<List<ServiceHostnameConfigurationDeveloperPortal>?>?
  developerPortals,

  /// One or more `management` blocks as documented below.
  final pulumi.Input<List<ServiceHostnameConfigurationManagement>?>?
  managements,

  /// One or more `portal` blocks as documented below.
  final pulumi.Input<List<ServiceHostnameConfigurationPortal>?>? portals,

  /// One or more `proxy` blocks as documented below.
  final pulumi.Input<List<ServiceHostnameConfigurationProxy>?>? proxies,

  /// One or more `scm` blocks as documented below.
  final pulumi.Input<List<ServiceHostnameConfigurationScm>?>? scms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'developerPortals':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceHostnameConfigurationDeveloperPortal>,
            List<Map<String, dynamic>>
          >(
            developerPortals,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceHostnameConfigurationDeveloperPortal,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managements':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceHostnameConfigurationManagement>,
            List<Map<String, dynamic>>
          >(
            managements,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceHostnameConfigurationManagement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'portals':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceHostnameConfigurationPortal>,
            List<Map<String, dynamic>>
          >(
            portals,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceHostnameConfigurationPortal,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'proxies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceHostnameConfigurationProxy>,
            List<Map<String, dynamic>>
          >(
            proxies,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceHostnameConfigurationProxy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scms':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceHostnameConfigurationScm>,
            List<Map<String, dynamic>>
          >(
            scms,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceHostnameConfigurationScm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      developerPortals: pulumi.decodeOptionalInput(
        map['developerPortals'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceHostnameConfigurationDeveloperPortal.fromMap,
        ),
      ),
      managements: pulumi.decodeOptionalInput(
        map['managements'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceHostnameConfigurationManagement.fromMap,
        ),
      ),
      portals: pulumi.decodeOptionalInput(
        map['portals'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceHostnameConfigurationPortal.fromMap,
        ),
      ),
      proxies: pulumi.decodeOptionalInput(
        map['proxies'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceHostnameConfigurationProxy.fromMap,
        ),
      ),
      scms: pulumi.decodeOptionalInput(
        map['scms'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceHostnameConfigurationScm.fromMap,
        ),
      ),
    );
  }
}
