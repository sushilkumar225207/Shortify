import '/components/action_button/action_button_widget.dart';
import '/components/creator_chip/creator_chip_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'shorts_feed_model.dart';
export 'shorts_feed_model.dart';

class ShortsFeedWidget extends StatefulWidget {
  const ShortsFeedWidget({super.key});

  static String routeName = 'ShortsFeed';
  static String routePath = '/shortsFeed';

  @override
  State<ShortsFeedWidget> createState() => _ShortsFeedWidgetState();
}

class _ShortsFeedWidgetState extends State<ShortsFeedWidget> {
  late ShortsFeedModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ShortsFeedModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Stack(
          alignment: AlignmentDirectional(-1, -1),
          children: [
            ClipRRect(
              child: Container(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CachedNetworkImage(
                      fadeInDuration: Duration(milliseconds: 0),
                      fadeOutDuration: Duration(milliseconds: 0),
                      imageUrl:
                          'https://dimg.dreamflow.cloud/v1/image/vibrant%20neon%20cyberpunk%20city%20street%20night%20cinematic%20motion',
                      fit: BoxFit.cover,
                      alignment: Alignment(0, 0),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            FlutterFlowTheme.of(context).onAccent53,
                            Colors.transparent,
                            Colors.transparent,
                            FlutterFlowTheme.of(context).onAccent80
                          ],
                          stops: [0, 0.2, 0.7, 1],
                          begin: AlignmentDirectional(0, -1),
                          end: AlignmentDirectional(0, 1),
                        ),
                        shape: BoxShape.rectangle,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Align(
              alignment: AlignmentDirectional(0, -1),
              child: Container(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(24, 60, 24, 0),
                  child: Container(
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 15,
                                    color:
                                        FlutterFlowTheme.of(context).primary40,
                                    offset: Offset(
                                      0,
                                      0,
                                    ),
                                    spreadRadius: 0,
                                  )
                                ],
                                shape: BoxShape.rectangle,
                              ),
                              child: Text(
                                'Shorts',
                                style: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .override(
                                      font: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w900,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .fontStyle,
                                      ),
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w900,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .fontStyle,
                                      lineHeight: 1.25,
                                    ),
                              ),
                            ),
                            Text(
                              'Feed',
                              style: FlutterFlowTheme.of(context)
                                  .headlineMedium
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w900,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .onPrimary80,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w900,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineMedium
                                        .fontStyle,
                                    lineHeight: 1.25,
                                  ),
                            ),
                          ].divide(SizedBox(width: 16)),
                        ),
                        FlutterFlowIconButton(
                          borderRadius: 8,
                          buttonSize: 44,
                          fillColor: Colors.transparent,
                          icon: Icon(
                            Icons.search_rounded,
                            color: FlutterFlowTheme.of(context).onPrimary,
                            size: 28,
                          ),
                          onPressed: () {
                            print('IconButton pressed ...');
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Align(
              alignment: AlignmentDirectional(1, 1),
              child: Container(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(24, 0, 24, 120),
                  child: Container(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        wrapWithModel(
                          model: _model.actionButtonModel1,
                          updateCallback: () => safeSetState(() {}),
                          child: ActionButtonWidget(
                            color: FlutterFlowTheme.of(context).secondary,
                            icon: Icon(
                              Icons.favorite_rounded,
                              color: FlutterFlowTheme.of(context).secondary,
                              size: 28,
                            ),
                            label: '1.2M',
                          ),
                        ),
                        wrapWithModel(
                          model: _model.actionButtonModel2,
                          updateCallback: () => safeSetState(() {}),
                          child: ActionButtonWidget(
                            color: FlutterFlowTheme.of(context).onPrimary,
                            icon: Icon(
                              Icons.chat_bubble_rounded,
                              color: FlutterFlowTheme.of(context).secondary,
                              size: 28,
                            ),
                            label: '45K',
                          ),
                        ),
                        wrapWithModel(
                          model: _model.actionButtonModel3,
                          updateCallback: () => safeSetState(() {}),
                          child: ActionButtonWidget(
                            color: FlutterFlowTheme.of(context).onPrimary,
                            icon: Icon(
                              Icons.share_rounded,
                              color: FlutterFlowTheme.of(context).secondary,
                              size: 28,
                            ),
                            label: 'Share',
                          ),
                        ),
                        wrapWithModel(
                          model: _model.actionButtonModel4,
                          updateCallback: () => safeSetState(() {}),
                          child: ActionButtonWidget(
                            color: FlutterFlowTheme.of(context).tertiary,
                            icon: Icon(
                              Icons.shortcut_rounded,
                              color: FlutterFlowTheme.of(context).secondary,
                              size: 28,
                            ),
                            label: 'Remix',
                          ),
                        ),
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(9999),
                            shape: BoxShape.rectangle,
                            border: Border.all(
                              color: FlutterFlowTheme.of(context).onPrimary20,
                              width: 2,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(4),
                            child: Container(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context).onAccent,
                                  borderRadius: BorderRadius.circular(9999),
                                  shape: BoxShape.rectangle,
                                ),
                                alignment: AlignmentDirectional(0, 0),
                                child: Icon(
                                  Icons.music_note_rounded,
                                  color: FlutterFlowTheme.of(context).secondary,
                                  size: 24,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ].divide(SizedBox(height: 24)),
                    ),
                  ),
                ),
              ),
            ),
            Align(
              alignment: AlignmentDirectional(-1, 1),
              child: Container(
                width: 320,
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Container(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        wrapWithModel(
                          model: _model.creatorChipModel,
                          updateCallback: () => safeSetState(() {}),
                          child: CreatorChipWidget(
                            avatarDesc:
                                'https://dimg.dreamflow.cloud/v1/image/neon%20portrait%20of%20a%20cool%20gamer',
                            name: 'CyberVibe',
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Exploring the neon streets of Tokyo after dark! 🌃✨ #cyberpunk #vibe #stream',
                              maxLines: 2,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color:
                                        FlutterFlowTheme.of(context).onPrimary,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                    lineHeight: 1.5,
                                  ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ].divide(SizedBox(height: 4)),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.music_note_rounded,
                              color: FlutterFlowTheme.of(context).onPrimary,
                              size: 16,
                            ),
                            Text(
                              'Original Sound - Nightcall (Kavinsky Remix)',
                              style: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    color:
                                        FlutterFlowTheme.of(context).onPrimary,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                    lineHeight: 1.3,
                                  ),
                            ),
                          ].divide(SizedBox(width: 8)),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  '0:42',
                                  style: FlutterFlowTheme.of(context)
                                      .labelSmall
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .onPrimary80,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .fontStyle,
                                        lineHeight: 1.2,
                                      ),
                                ),
                                Text(
                                  '1:00',
                                  style: FlutterFlowTheme.of(context)
                                      .labelSmall
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .onPrimary80,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .fontStyle,
                                        lineHeight: 1.2,
                                      ),
                                ),
                              ],
                            ),
                            Container(
                              height: 4,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context).onPrimary20,
                                borderRadius: BorderRadius.circular(9999),
                                shape: BoxShape.rectangle,
                              ),
                              child: Stack(
                                alignment: AlignmentDirectional(0, 0),
                                children: [
                                  Container(
                                    height: 4,
                                    decoration: BoxDecoration(
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 10,
                                          color: FlutterFlowTheme.of(context)
                                              .primary53,
                                          offset: Offset(
                                            0,
                                            0,
                                          ),
                                          spreadRadius: 0,
                                        )
                                      ],
                                      borderRadius: BorderRadius.circular(9999),
                                      shape: BoxShape.rectangle,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ].divide(SizedBox(height: 4)),
                        ),
                      ].divide(SizedBox(height: 16)),
                    ),
                  ),
                ),
              ),
            ),
            Container(
              width: 0,
              height: 0,
            ),
            Align(
              alignment: AlignmentDirectional(-1, -1),
              child: Container(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(24, 50, 24, 0),
                  child: Container(
                    child: FlutterFlowIconButton(
                      borderRadius: 9999,
                      buttonSize: 40,
                      fillColor: FlutterFlowTheme.of(context).onAccent27,
                      icon: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: FlutterFlowTheme.of(context).onPrimary,
                        size: 20,
                      ),
                      onPressed: () {
                        print('IconButton pressed ...');
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
