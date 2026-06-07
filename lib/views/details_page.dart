// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:asfasfasf/views/ediet_view.dart';
import 'package:asfasfasf/views/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:asfasfasf/controller/notes_controller.dart';
import 'package:asfasfasf/constants/app_strings.dart';

class DetailsPage extends StatelessWidget {
  final NotesController _controller = Get.find();
  int index;
  DetailsPage({
    super.key,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.detailsTitle),
        actions: [
          IconButton(
              onPressed: () => Get.to(() => EditPage(index: index)),
              icon: const Icon(Icons.edit)),
          IconButton(
              onPressed: () {
                Get.bottomSheet(
                  SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 20.h),
                          child: TextButton(
                            onPressed: () {
                              Get.defaultDialog(
                                confirmTextColor: Colors.black54,
                                buttonColor: const Color(0xFFFF5C65),
                                onConfirm: () {
                                  _controller
                                      .deleteNote(_controller.notes[index].id!);
                                  Get.offAll(HomePage());
                                },
                                middleText: AppStrings.confirmDeleteNoteMessage,
                                onCancel: () => Get.back(),
                              );
                            },
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 20.w,
                                ),
                                const Icon(
                                  Icons.delete,
                                ),
                                SizedBox(
                                  width: 20.w,
                                ),
                                Text(
                                  AppStrings.delete,
                                  style: TextStyle(
                                    fontSize: 20.sp,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 20.h),
                          child: TextButton(
                            onPressed: () {
                              _controller.shareNote(
                                _controller.notes[index].title!,
                                _controller.notes[index].content!,
                              );
                            },
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 20.w,
                                ),
                                const Icon(
                                  Icons.share,
                                ),
                                SizedBox(
                                  width: 20.w,
                                ),
                                Text(
                                  AppStrings.share,
                                  style: TextStyle(
                                    fontSize: 20.sp,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                            left: 20.w,
                            top: 10.h,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${AppStrings.createdLabel}  ${_controller.notes[index].timeCreated!}",
                                style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(
                                height: 15.h,
                              ),
                              Text(
                                "${AppStrings.contentWordCountLabel}  ${_controller.notes[index].contentWordCount.toString()}",
                                style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(
                                height: 15.h,
                              ),
                              Text(
                                "${AppStrings.contentCharCountLabel}  ${_controller.notes[index].contentCharCount.toString()}",
                                style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(
                                height: 15.h,
                              ),
                              Text(
                                AppStrings.createdForRody,
                                style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  backgroundColor: Colors.white,
                );
              },
              icon: const Icon(Icons.more_vert))
        ],
      ),
      body: GetBuilder<NotesController>(
        builder: (_) => Scrollbar(
          child: Container(
            padding: EdgeInsets.only(
              left: 15.w,
              right: 15.w,
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 10.h,
                  ),
                  SelectableText(
                    _controller.notes[index].title!,
                    style: TextStyle(
                      fontSize: 27.sp,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Text(
                    "${AppStrings.lastEditedLabel} ${_controller.notes[index].timeEdited!}",
                    style: TextStyle(
                      fontSize: 17.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  SelectableText(
                    _controller.notes[index].content!,
                    style: TextStyle(
                      fontSize: 22.sp,
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget TitleText() {
    return Text(
      _controller.notes[index].title!,
      style: TextStyle(
          fontSize: 27.sp, fontWeight: FontWeight.bold, letterSpacing: 1),
    );
  }

  Widget ContentText() {
    return Text(_controller.notes[index].content!,
        style: TextStyle(
          fontSize: 22.sp,
        ));
  }
}
