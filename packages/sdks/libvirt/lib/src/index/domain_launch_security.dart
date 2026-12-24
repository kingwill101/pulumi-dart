// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_launch_security_sev.dart';
import 'domain_launch_security_sevsnp.dart';
import 'domain_launch_security_tdx.dart';

class const DomainLaunchSecurity({
  /// Enables protection mode for s390 virtual machines to enhance security.
  final pulumi.Input<bool?>? s390pv,

  /// Configures Secure Encrypted Virtualization (SEV) features for the domain.
  final pulumi.Input<DomainLaunchSecuritySev?>? sev,

  /// Configures protection mode for SEV-Shared Non-Pageable (SEV-SNP) in the domain.
  final pulumi.Input<DomainLaunchSecuritySevsnp?>? sevsnp,

  /// Configures Trusted Domain Extensions (TDX) security features for the domain.
  final pulumi.Input<DomainLaunchSecurityTdx?>? tdx,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's390pv': ?s390pv,
      'sev':
          ?pulumi.Input.mapOptionalInputValue<
            DomainLaunchSecuritySev,
            Map<String, dynamic>
          >(sev, (value) => value.toMap()),
      'sevsnp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainLaunchSecuritySevsnp,
            Map<String, dynamic>
          >(sevsnp, (value) => value.toMap()),
      'tdx':
          ?pulumi.Input.mapOptionalInputValue<
            DomainLaunchSecurityTdx,
            Map<String, dynamic>
          >(tdx, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s390pv: pulumi.decodeOptionalInput(map['s390pv'], pulumi.decodeBool),
      sev: pulumi.decodeOptionalObjectInput(
        map['sev'],
        DomainLaunchSecuritySev.fromMap,
      ),
      sevsnp: pulumi.decodeOptionalObjectInput(
        map['sevsnp'],
        DomainLaunchSecuritySevsnp.fromMap,
      ),
      tdx: pulumi.decodeOptionalObjectInput(
        map['tdx'],
        DomainLaunchSecurityTdx.fromMap,
      ),
    );
  }
}
