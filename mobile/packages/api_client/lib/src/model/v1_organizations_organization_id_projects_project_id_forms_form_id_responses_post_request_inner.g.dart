// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_organizations_organization_id_projects_project_id_forms_form_id_responses_post_request_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner
    extends V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner {
  @override
  final String? id;
  @override
  final BuiltList<int>? intValues;
  @override
  final BuiltList<String>? textValues;

  factory _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner(
          [void Function(
                  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInnerBuilder)?
              updates]) =>
      (new V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInnerBuilder()
            ..update(updates))
          ._build();

  _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner._(
      {this.id, this.intValues, this.textValues})
      : super._();

  @override
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner
      rebuild(
              void Function(
                      V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInnerBuilder)
                  updates) =>
          (toBuilder()..update(updates)).build();

  @override
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInnerBuilder
      toBuilder() =>
          new V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInnerBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner &&
        id == other.id &&
        intValues == other.intValues &&
        textValues == other.textValues;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, intValues.hashCode);
    _$hash = $jc(_$hash, textValues.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner')
          ..add('id', id)
          ..add('intValues', intValues)
          ..add('textValues', textValues))
        .toString();
  }
}

class V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInnerBuilder
    implements
        Builder<
            V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner,
            V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInnerBuilder> {
  _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner?
      _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  ListBuilder<int>? _intValues;
  ListBuilder<int> get intValues =>
      _$this._intValues ??= new ListBuilder<int>();
  set intValues(ListBuilder<int>? intValues) => _$this._intValues = intValues;

  ListBuilder<String>? _textValues;
  ListBuilder<String> get textValues =>
      _$this._textValues ??= new ListBuilder<String>();
  set textValues(ListBuilder<String>? textValues) =>
      _$this._textValues = textValues;

  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInnerBuilder() {
    V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner
        ._defaults(this);
  }

  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInnerBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _intValues = $v.intValues?.toBuilder();
      _textValues = $v.textValues?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner;
  }

  @override
  void update(
      void Function(
              V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInnerBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner
      build() => _build();

  _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner
      _build() {
    _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner
        _$result;
    try {
      _$result = _$v ??
          new _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner
              ._(
            id: id,
            intValues: _intValues?.build(),
            textValues: _textValues?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'intValues';
        _intValues?.build();
        _$failedField = 'textValues';
        _textValues?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesPostRequestInner',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
