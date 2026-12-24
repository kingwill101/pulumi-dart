// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_domain_developer_portal.dart';
import 'custom_domain_gateway.dart';
import 'custom_domain_management.dart';
import 'custom_domain_portal.dart';
import 'custom_domain_scm.dart';

/// {@template pulumi_apimanagement_custom_domain_custom_domain_args_doc}
/// The set of arguments for CustomDomain.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_custom_domain_custom_domain_args_doc}
class const CustomDomainArgs({
  /// The ID of the API Management service for which to configure Custom Domains. Changing this forces a new API Management Custom Domain resource to be created.
  required final pulumi.Input<String> apiManagementId,

  /// One or more `developerPortal` blocks as defined below.
  final pulumi.Input<List<CustomDomainDeveloperPortal>?>? developerPortals,

  /// One or more `gateway` blocks as defined below.
  final pulumi.Input<List<CustomDomainGateway>?>? gateways,

  /// One or more `management` blocks as defined below.
  final pulumi.Input<List<CustomDomainManagement>?>? managements,

  /// One or more `portal` blocks as defined below.
  final pulumi.Input<List<CustomDomainPortal>?>? portals,

  /// One or more `scm` blocks as defined below.
  final pulumi.Input<List<CustomDomainScm>?>? scms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementId': apiManagementId,
      'developerPortals':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomDomainDeveloperPortal>,
            List<Map<String, dynamic>>
          >(
            developerPortals,
            (value) =>
                pulumi.Input.encodeList<
                  CustomDomainDeveloperPortal,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gateways':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomDomainGateway>,
            List<Map<String, dynamic>>
          >(
            gateways,
            (value) =>
                pulumi.Input.encodeList<
                  CustomDomainGateway,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managements':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomDomainManagement>,
            List<Map<String, dynamic>>
          >(
            managements,
            (value) =>
                pulumi.Input.encodeList<
                  CustomDomainManagement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'portals':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomDomainPortal>,
            List<Map<String, dynamic>>
          >(
            portals,
            (value) =>
                pulumi.Input.encodeList<
                  CustomDomainPortal,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scms':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomDomainScm>,
            List<Map<String, dynamic>>
          >(
            scms,
            (value) =>
                pulumi.Input.encodeList<CustomDomainScm, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementId: pulumi.decodeInput(
        map['apiManagementId'],
        pulumi.decodeString,
      ),
      developerPortals: pulumi.decodeOptionalInput(
        map['developerPortals'],
        (value) =>
            pulumi.decodeObjectList(value, CustomDomainDeveloperPortal.fromMap),
      ),
      gateways: pulumi.decodeOptionalInput(
        map['gateways'],
        (value) => pulumi.decodeObjectList(value, CustomDomainGateway.fromMap),
      ),
      managements: pulumi.decodeOptionalInput(
        map['managements'],
        (value) =>
            pulumi.decodeObjectList(value, CustomDomainManagement.fromMap),
      ),
      portals: pulumi.decodeOptionalInput(
        map['portals'],
        (value) => pulumi.decodeObjectList(value, CustomDomainPortal.fromMap),
      ),
      scms: pulumi.decodeOptionalInput(
        map['scms'],
        (value) => pulumi.decodeObjectList(value, CustomDomainScm.fromMap),
      ),
    );
  }
}
