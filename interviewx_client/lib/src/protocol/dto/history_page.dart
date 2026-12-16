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
import '../dto/history_item.dart' as _i8nret0v;

abstract class HistoryPage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HistoryPage._({
    required this.items,
    required this.total,
  });

  factory HistoryPage({
    required List<_i8nret0v.HistoryItem> items,
    required int total,
  }) = _HistoryPageImpl;

  factory HistoryPage.fromJson(Map<String, dynamic> jsonSerialization) {
    return HistoryPage(
      items: _i2oid16p.Protocol().deserialize<List<_i8nret0v.HistoryItem>>(
        jsonSerialization['items'],
      ),
      total: jsonSerialization['total'] as int,
    );
  }

  List<_i8nret0v.HistoryItem> items;

  int total;

  /// Returns a shallow copy of this [HistoryPage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HistoryPage copyWith({
    List<_i8nret0v.HistoryItem>? items,
    int? total,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HistoryPage',
      'items': items.toJson(valueToJson: (v) => v.toJson()),
      'total': total,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HistoryPage',
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'total': total,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _HistoryPageImpl extends HistoryPage {
  _HistoryPageImpl({
    required List<_i8nret0v.HistoryItem> items,
    required int total,
  }) : super._(
         items: items,
         total: total,
       );

  /// Returns a shallow copy of this [HistoryPage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HistoryPage copyWith({
    List<_i8nret0v.HistoryItem>? items,
    int? total,
  }) {
    return HistoryPage(
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      total: total ?? this.total,
    );
  }
}
