// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_launch_security_tdx_quote_generation_service.dart';

class const DomainLaunchSecurityTdx({
  /// Sets the MR configuration identifier for TDX in the domain.
  final pulumi.Input<String?>? mrConfigId,

  /// Configures the MR owner field for TDX security in the domain.
  final pulumi.Input<String?>? mrOwner,

  /// Sets the configuration for the MR owner in the TDX environment.
  final pulumi.Input<String?>? mrOwnerConfig,

  /// Configures the security policy for TDX operations within the domain.
  final pulumi.Input<double?>? policy,

  /// Configures the quote generation service for TDX in the domain.
  final pulumi.Input<DomainLaunchSecurityTdxQuoteGenerationService?>?
  quoteGenerationService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mrConfigId': ?mrConfigId,
      'mrOwner': ?mrOwner,
      'mrOwnerConfig': ?mrOwnerConfig,
      'policy': ?policy,
      'quoteGenerationService':
          ?pulumi.Input.mapOptionalInputValue<
            DomainLaunchSecurityTdxQuoteGenerationService,
            Map<String, dynamic>
          >(quoteGenerationService, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mrConfigId: pulumi.decodeOptionalInput(
        map['mrConfigId'],
        pulumi.decodeString,
      ),
      mrOwner: pulumi.decodeOptionalInput(map['mrOwner'], pulumi.decodeString),
      mrOwnerConfig: pulumi.decodeOptionalInput(
        map['mrOwnerConfig'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeNumber),
      quoteGenerationService: pulumi.decodeOptionalObjectInput(
        map['quoteGenerationService'],
        DomainLaunchSecurityTdxQuoteGenerationService.fromMap,
      ),
    );
  }
}
