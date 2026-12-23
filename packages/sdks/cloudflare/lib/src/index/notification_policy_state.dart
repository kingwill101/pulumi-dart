// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'notification_policy_filters.dart';
import 'notification_policy_mechanisms.dart';

/// Input properties used for looking up and filtering NotificationPolicy resources.
class NotificationPolicyState {
  /// The account id
  final pulumi.Input<String?>? accountId;
  /// Optional specification of how often to re-alert from the same incident, not support on all alert types.
  final pulumi.Input<String?>? alertInterval;
  /// Refers to which event will trigger a Notification dispatch. You can use the endpoint to get available alert types which then will give you a list of possible values. This enum lists every alert type, not the ones a given account can create, since some types depend on entitlements or account type. To get the alert types an account can create, call `GET /accounts/{account_id}/alerting/v3/available_alerts`.
  /// Available values: "abuse*report*alert", "access*custom*certificate*expiration*type", "advanced*ddos*attack*l4*alert", "advanced*ddos*attack*l7*alert", "advanced*http*alert*error", "attack*lifecycle", "bgp*advertisement*change", "bgp*hijack*notification", "billing*budget*alert", "billing*usage*alert", "block*notification*block*removed", "block*notification*new*block", "block*notification*review*rejected", "bot*traffic*basic*alert", "brand*protection*alert", "brand*protection*digest", "casb*weekly*digest", "clickhouse*alert*fw*anomaly", "clickhouse*alert*fw*ent*anomaly", "closed*port*scan*alert", "cloudforce*one*request*notification", "cmd*managed*defense*notification", "cni*maintenance*notification", "containers*security*alert", "custom*analytics", "custom*bot*detection*alert", "custom*ssl*certificate*event*type", "dedicated*ssl*certificate*event*type", "device*connectivity*anomaly*alert", "dex*device*connectivity*alert", "dex*synthetic*test*availability*alert", "dex*synthetic*test*latency*alert", "dos*attack*l4", "dos*attack*l7", "executive*communications", "expiring*service*token*alert", "failing*logpush*job*disabled*alert", "fbm*auto*advertisement", "fbm*dosd*attack", "fbm*volumetric*attack", "health*check*status*notification", "hostname*aop*custom*certificate*expiration*type", "http*alert*edge*error", "http*alert*origin*error", "image*notification", "image*resizing*notification", "incident*alert", "leaked*service*token*alert", "load*balancing*health*alert", "load*balancing*pool*enablement*alert", "log*explorer*ingest*rate*limit", "log*explorer*scheduled*query*results*alert", "logo*match*alert", "magic*endpoint*healthcheck*alert", "magic*tunnel*health*check*event", "magic*wan*tunnel*health", "maintenance*event*notification", "mtls*certificate*store*certificate*expiration*type", "open*port*scan*alert", "pages*event*alert", "radar*notification", "real*origin*monitoring", "scriptmonitor*alert*new*code*change*detections", "scriptmonitor*alert*new*hosts", "scriptmonitor*alert*new*malicious*hosts", "scriptmonitor*alert*new*malicious*scripts", "scriptmonitor*alert*new*malicious*url", "scriptmonitor*alert*new*max*length*resource*url", "scriptmonitor*alert*new*resources", "secondary*dns*all*primaries*failing", "secondary*dns*primaries*failing", "secondary*dns*warning", "secondary*dns*zone*successfully*updated", "secondary*dns*zone*validation*warning", "security*insights*alert", "sentinel*alert", "stakeout*credential*leak*alert", "stakeout*saved*query*daily*digest*alert", "stakeout*saved*query*immediate*alert", "stream*live*notifications", "synthetic*test*latency*alert", "synthetic*test*low*availability*alert", "traffic*anomalies*alert", "tunnel*health*event", "tunnel*update*event", "universal*ssl*event*type", "web*analytics*metrics*update", "workers*for*platforms*security*alert", "workers*observability*alert", "workers*observability*real*time*issue", "zone*aop*custom*certificate*expiration_type".
  final pulumi.Input<String?>? alertType;
  final pulumi.Input<String?>? created;
  /// Optional description for the Notification policy.
  final pulumi.Input<String?>? description;
  /// Whether or not the Notification policy is enabled.
  final pulumi.Input<bool?>? enabled;
  /// Optional filters that allow you to be alerted only on a subset of events for that alert type based on some criteria. This is only available for select alert types. See alert type documentation for more details.
  final pulumi.Input<NotificationPolicyFilters?>? filters;
  /// List of IDs that will be used when dispatching a notification. IDs for email type will be the email address.
  final pulumi.Input<NotificationPolicyMechanisms?>? mechanisms;
  final pulumi.Input<String?>? modified;
  /// Name of the policy.
  final pulumi.Input<String?>? name;

  /// Creates a new [NotificationPolicyState].
  /// [accountId] The account id
  /// [alertInterval] Optional specification of how often to re-alert from the same incident, not support on all alert types.
  /// [alertType] Refers to which event will trigger a Notification dispatch. You can use the endpoint to get available alert types which then will give you a list of possible values. This enum lists every alert type, not the ones a given account can create, since some types depend on entitlements or account type. To get the alert types an account can create, call `GET /accounts/{account_id}/alerting/v3/available_alerts`.
  /// [created] Optional.
  /// [description] Optional description for the Notification policy.
  /// [enabled] Whether or not the Notification policy is enabled.
  /// [filters] Optional filters that allow you to be alerted only on a subset of events for that alert type based on some criteria. This is only available for select alert types. See alert type documentation for more details.
  /// [mechanisms] List of IDs that will be used when dispatching a notification. IDs for email type will be the email address.
  /// [modified] Optional.
  /// [name] Name of the policy.
  const NotificationPolicyState({
    this.accountId,
    this.alertInterval,
    this.alertType,
    this.created,
    this.description,
    this.enabled,
    this.filters,
    this.mechanisms,
    this.modified,
    this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'alertInterval': ?alertInterval,
      'alertType': ?alertType,
      'created': ?created,
      'description': ?description,
      'enabled': ?enabled,
      'filters': ?pulumi.Input.mapOptionalInputValue<NotificationPolicyFilters, Map<String, dynamic>>(filters, (value) => value.toMap()),
      'mechanisms': ?pulumi.Input.mapOptionalInputValue<NotificationPolicyMechanisms, Map<String, dynamic>>(mechanisms, (value) => value.toMap()),
      'modified': ?modified,
      'name': ?name,
    };
  }

  factory NotificationPolicyState.fromMap(Map<String, dynamic> map) {
    return NotificationPolicyState(
      accountId: (() { final guardedValue = map['accountId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      alertInterval: (() { final guardedValue = map['alertInterval']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      alertType: (() { final guardedValue = map['alertType']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      created: (() { final guardedValue = map['created']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      description: (() { final guardedValue = map['description']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      enabled: (() { final guardedValue = map['enabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      filters: (() { final guardedValue = map['filters']; if (guardedValue == null) return null; return pulumi.Input.fromValue(NotificationPolicyFilters.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      mechanisms: (() { final guardedValue = map['mechanisms']; if (guardedValue == null) return null; return pulumi.Input.fromValue(NotificationPolicyMechanisms.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      modified: (() { final guardedValue = map['modified']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
