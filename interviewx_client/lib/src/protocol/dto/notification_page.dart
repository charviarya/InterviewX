/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:interviewx_client/src/protocol/protocol.dart' as _i2oid16p;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../app_notification.dart' as _ix0frz4u;

abstract class NotificationPage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NotificationPage._({
    required this.items,
    required this.total,
    required this.unread,
  });

  factory NotificationPage({
    required List<_ix0frz4u.AppNotification> items,
    required int total,
    required int unread,
  }) = _NotificationPageImpl;

  factory NotificationPage.fromJson(Map<String, dynamic> jsonSerialization) {
    return NotificationPage(
      items: _i2oid16p.Protocol().deserialize<List<_ix0frz4u.AppNotification>>(
        jsonSerialization['items'],
      ),
      total: jsonSerialization['total'] as int,
      unread: jsonSerialization['unread'] as int,
    );
  }

  List<_ix0frz4u.AppNotification> items;

  int total;

  int unread;

  /// Returns a shallow copy of this [NotificationPage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NotificationPage copyWith({
    List<_ix0frz4u.AppNotification>? items,
    int? total,
    int? unread,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NotificationPage',
      'items': items.toJson(valueToJson: (v) => v.toJson()),
      'total': total,
      'unread': unread,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NotificationPage',
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'total': total,
      'unread': unread,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _NotificationPageImpl extends NotificationPage {
  _NotificationPageImpl({
    required List<_ix0frz4u.AppNotification> items,
    required int total,
    required int unread,
  }) : super._(
         items: items,
         total: total,
         unread: unread,
       );

  /// Returns a shallow copy of this [NotificationPage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NotificationPage copyWith({
    List<_ix0frz4u.AppNotification>? items,
    int? total,
    int? unread,
  }) {
    return NotificationPage(
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      total: total ?? this.total,
      unread: unread ?? this.unread,
    );
  }
}
