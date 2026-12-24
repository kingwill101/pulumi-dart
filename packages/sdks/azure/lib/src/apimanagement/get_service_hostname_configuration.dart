// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_hostname_configuration_developer_portal.dart';
import 'get_service_hostname_configuration_management.dart';
import 'get_service_hostname_configuration_portal.dart';
import 'get_service_hostname_configuration_proxy.dart';
import 'get_service_hostname_configuration_scm.dart';

class const GetServiceHostnameConfiguration({
  /// One or more `developerPortal` blocks as documented below.
  required final pulumi.Input<
    List<GetServiceHostnameConfigurationDeveloperPortal>
  >
  developerPortals,

  /// One or more `management` blocks as documented below.
  required final pulumi.Input<List<GetServiceHostnameConfigurationManagement>>
  managements,

  /// One or more `portal` blocks as documented below.
  required final pulumi.Input<List<GetServiceHostnameConfigurationPortal>>
  portals,

  /// One or more `proxy` blocks as documented below.
  required final pulumi.Input<List<GetServiceHostnameConfigurationProxy>>
  proxies,

  /// One or more `scm` blocks as documented below.
  required final pulumi.Input<List<GetServiceHostnameConfigurationScm>> scms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'developerPortals':
          pulumi.Input.mapInputValue<
            List<GetServiceHostnameConfigurationDeveloperPortal>,
            List<Map<String, dynamic>>
          >(
            developerPortals,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceHostnameConfigurationDeveloperPortal,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managements':
          pulumi.Input.mapInputValue<
            List<GetServiceHostnameConfigurationManagement>,
            List<Map<String, dynamic>>
          >(
            managements,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceHostnameConfigurationManagement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'portals':
          pulumi.Input.mapInputValue<
            List<GetServiceHostnameConfigurationPortal>,
            List<Map<String, dynamic>>
          >(
            portals,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceHostnameConfigurationPortal,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'proxies':
          pulumi.Input.mapInputValue<
            List<GetServiceHostnameConfigurationProxy>,
            List<Map<String, dynamic>>
          >(
            proxies,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceHostnameConfigurationProxy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scms':
          pulumi.Input.mapInputValue<
            List<GetServiceHostnameConfigurationScm>,
            List<Map<String, dynamic>>
          >(
            scms,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceHostnameConfigurationScm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      developerPortals: pulumi.decodeInput(
        map['developerPortals'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceHostnameConfigurationDeveloperPortal.fromMap,
        ),
      ),
      managements: pulumi.decodeInput(
        map['managements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceHostnameConfigurationManagement.fromMap,
        ),
      ),
      portals: pulumi.decodeInput(
        map['portals'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceHostnameConfigurationPortal.fromMap,
        ),
      ),
      proxies: pulumi.decodeInput(
        map['proxies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceHostnameConfigurationProxy.fromMap,
        ),
      ),
      scms: pulumi.decodeInput(
        map['scms'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceHostnameConfigurationScm.fromMap,
        ),
      ),
    );
  }
}
