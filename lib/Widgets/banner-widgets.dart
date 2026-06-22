// ignore_for_file: prefer_const_constructors

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get_x/get_core/src/get_main.dart';
import 'package:get_x/get_instance/src/extension_instance.dart';
import 'package:get_x/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../Controllers/banners_controller.dart';

class BannerWidget extends StatefulWidget {
  const BannerWidget({super.key});

  @override
  State<BannerWidget> createState() => _BannerWidgetState();
}

class _BannerWidgetState extends State<BannerWidget> {
  final bannerController _bannerController = Get.put(bannerController());

  final PageController _pageController = PageController();
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: Obx(
            () => PageView.builder(
          controller: _pageController,
          itemCount: _bannerController.bannerUrls.length,
          onPageChanged: (index) {
            setState(() {
              currentPage = index;
            });
          },
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: CachedNetworkImage(
                  imageUrl: _bannerController.bannerUrls[index],
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Center(
                    child: CupertinoActivityIndicator(),
                  ),
                  errorWidget: (context, url, error) =>
                      Icon(Icons.error),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}