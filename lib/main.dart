import 'dart:ui';

import 'package:app/CustomText.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_strategy/url_strategy.dart';

import 'constants.dart';
import 'recent_work_section.dart';
import 'Method.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setPathUrlStrategy();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    const String fFam = 'Avenir';
    return MaterialApp(
      title: 'Pixiepedia - Anime Streaming App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(),
        textTheme: TextTheme(
          titleLarge: TextStyle(
            fontFamily: fFam,
            fontWeight: FontWeight.w700,
            fontSize: 18,
            color: primaryTextColor,
          ),
          headlineSmall: TextStyle(
              fontFamily: fFam,
              fontWeight: FontWeight.w700,
              fontSize: 20,
              color: primaryTextColor),
          headlineMedium: TextStyle(
              fontFamily: fFam,
              fontWeight: FontWeight.w700,
              color: primaryTextColor,
              fontSize: 24),
          titleMedium: TextStyle(
            fontFamily: fFam,
            color: secondaryTextColor,
            fontWeight: FontWeight.w200,
            fontSize: 18,
          ),
          titleSmall: TextStyle(
            fontFamily: fFam,
            color: primaryTextColor,
            fontWeight: FontWeight.w400,
            fontSize: 14,
          ),
          bodyLarge: TextStyle(
            fontFamily: fFam,
            fontWeight: FontWeight.w400,
            color: primaryTextColor,
            fontSize: 14,
          ),
          bodyMedium: TextStyle(
            fontFamily: fFam,
            color: secondaryTextColor,
            fontSize: 12,
          ),
          bodySmall: const TextStyle(
              fontFamily: fFam,
              color: Color(0xff7B8BB2),
              fontSize: 10,
              fontWeight: FontWeight.w800),
        ),
      ),
      home: const HomePage(),
    );
  }
}

Color primaryTextColor = const Color(0xFF414C6B);
Color secondaryTextColor = const Color(0xFFE4979E);

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Method method = Method();

  bool deviceIsWeb = false;

  downloadNow() {
    final url = Uri.parse("https://pixiepedia.page.link/download");
    launchUrl(url, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).size.width > 1000) {
      setState(() {
        deviceIsWeb = true;
      });
    } else {
      setState(() {
        deviceIsWeb = false;
      });
    }
    const String fFam = 'Avenir';
    final ThemeData themeData = Theme.of(context);
    final Size size = MediaQuery.of(context).size;
    Color primary = const Color(0xff0A192F);
    return Scaffold(
      // color: const Color(0xff202125),
      backgroundColor: primary,
      body: SafeArea(
        child: Stack(
          children: [
            Wrap(
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: size.width * 0.09,
                      height: size.height,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(
                              icon: const Icon(Icons.change_history),
                              color: const Color(0xffA8B2D1),
                              iconSize: 16,
                              onPressed: () {
                                Share.share(
                                    'Do you want to watch anime for free? Stream thousands of anime series on Pixiepedia, your ultimate destination for high quality anime. Dive into captivating stories, explore new worlds, and unleash your inner otaku. Start your anime adventure now!\nhttps://pixiepedia.site');
                              }),
                          IconButton(
                              icon: const Icon(Icons.call),
                              color: const Color(0xffA8B2D1),
                              iconSize: 16,
                              onPressed: () {
                                method.launchCaller();
                              }),
                          IconButton(
                              icon: const Icon(Icons.mail),
                              color: const Color(0xffA8B2D1),
                              iconSize: 16,
                              onPressed: () {
                                method.launchEmail();
                              }),
                          Padding(
                            padding: const EdgeInsets.only(top: 16),
                            child: Container(
                              height: size.height * 0.20,
                              width: 2,
                              color: const Color(0xffA8B2D1),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: SizedBox(
                        height: size.height,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: CustomScrollView(
                            slivers: [
                              SliverList(
                                delegate: SliverChildListDelegate(
                                  [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(height: size.height * .06),
                                        const S64(),
                                        const CustomText(
                                            text: "Hey there, welcome to",
                                            textsize: 16,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xff41FBDA),
                                            letterSpacing: 1.6),
                                        const SizedBox(height: 6),
                                        const CustomText(
                                            text: "Pixiepedia.",
                                            textsize: 56,
                                            color: Color(0xffCCD6F6),
                                            fontWeight: FontWeight.w900),
                                        Text(
                                          "Best app to watch anime for free!",
                                          style: TextStyle(
                                              fontSize: 48,
                                              fontWeight: FontWeight.bold,
                                              color: const Color(0xffCCD6F6)
                                                  .withOpacity(0.6)),
                                        ),
                                        Center(
                                          child: Container(
                                            alignment: Alignment.center,
                                            width: deviceIsWeb
                                                ? MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.7
                                                : MediaQuery.of(context)
                                                    .size
                                                    .width,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Container(
                                                  margin: const EdgeInsets.only(
                                                      top: 48),
                                                  padding: const EdgeInsets
                                                          .symmetric(
                                                      horizontal: 24,
                                                      vertical: 24),
                                                  decoration: BoxDecoration(
                                                    color: Colors.grey
                                                        .withOpacity(0.16),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16),
                                                  ),
                                                  child: Column(
                                                    children: [
                                                      Text(
                                                        'Do You Want To Watch Your Favorite Anime Online For Free?',
                                                        style: themeData
                                                            .textTheme
                                                            .titleLarge!
                                                            .apply(
                                                                color: Colors
                                                                    .white),
                                                      ),
                                                      const SizedBox(
                                                          height: 12),
                                                      Text(
                                                        'Look no further than Pixiepedia! Get ready to embark on a thrilling adventure into the captivating world of anime.',
                                                        style: themeData
                                                            .textTheme
                                                            .titleSmall!
                                                            .apply(
                                                          color: const Color(
                                                              0xffEBEAEA),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                const S64(),
                                                ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                  child: Image.asset(
                                                    "assets/anime.png",
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                                const S64(),
                                                Center(
                                                  child: Material(
                                                    color: Colors.transparent,
                                                    elevation: 0,
                                                    child: InkWell(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                      splashColor: Colors.white,
                                                      onTap: downloadNow,
                                                      child: Ink(
                                                        decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8),
                                                            color: const Color(
                                                                0xffFA627D)),
                                                        padding:
                                                            const EdgeInsets
                                                                    .symmetric(
                                                                vertical: 14),
                                                        child: Center(
                                                          child: Text(
                                                            "Download Now",
                                                            style: Theme
                                                                    .of(context)
                                                                .textTheme
                                                                .labelLarge
                                                                ?.copyWith(
                                                                    color: Colors
                                                                        .white,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontFamily:
                                                                        fFam),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(height: 16),
                                                const DownloadLinks(),
                                                const S64(),
                                                Container(
                                                  padding: const EdgeInsets
                                                          .symmetric(
                                                      horizontal: 24,
                                                      vertical: 24),
                                                  decoration: BoxDecoration(
                                                    color: Colors.grey
                                                        .withOpacity(0.16),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16),
                                                  ),
                                                  child: RichText(
                                                    text: const TextSpan(
                                                      style: TextStyle(
                                                          fontFamily: fFam),
                                                      children: [
                                                        TextSpan(
                                                            text:
                                                                "Most Searched Animes: ",
                                                            style: TextStyle(
                                                                color: Color(
                                                                    0xffFBA059),
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold)),
                                                        TextSpan(
                                                          text:
                                                              "One Piece, Naruto: Shippuden, Demon Slayer Movie: Mugen Train, Boruto: Naruto Next Generations, Chainsaw Man, Jujutsu Kaisen, My Hero Academia, Demon Slayer: Kimetsu no Yaiba, Attack on Titan, Black Clover...",
                                                          style: TextStyle(
                                                              fontSize: 14,
                                                              height: 1.5,
                                                              color:
                                                                  Colors.white),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                const S64(),
                                                const Center(
                                                    child: RecentWorkSection()),
                                                const S64(),
                                                Container(
                                                  alignment: Alignment.center,
                                                  constraints:
                                                      const BoxConstraints(
                                                          maxHeight: 520,
                                                          minHeight: 300),
                                                  width: double.infinity,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            32),
                                                    image:
                                                        const DecorationImage(
                                                      fit: BoxFit.cover,
                                                      image: AssetImage(
                                                          "assets/images/background.png"),
                                                    ),
                                                  ),
                                                  child: Stack(
                                                    children: [
                                                      ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(32),
                                                        child: BackdropFilter(
                                                          filter:
                                                              ImageFilter.blur(
                                                                  sigmaX: 10,
                                                                  sigmaY: 10),
                                                          child: Container(
                                                            padding: const EdgeInsets
                                                                    .symmetric(
                                                                horizontal:
                                                                    kDefaultPadding *
                                                                        2),
                                                            constraints:
                                                                const BoxConstraints(
                                                                    maxWidth:
                                                                        1000,
                                                                    maxHeight:
                                                                        360),
                                                            width:
                                                                double.infinity,
                                                            color: Colors.white
                                                                .withOpacity(0),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .center,
                                                              children: [
                                                                Row(
                                                                  children: [
                                                                    if (deviceIsWeb)
                                                                      Image
                                                                          .asset(
                                                                        "assets/promo.png",
                                                                        height:
                                                                            300,
                                                                      ),
                                                                    Expanded(
                                                                      child:
                                                                          Column(
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: [
                                                                          const Text(
                                                                            "Share Pixiepedia with your friends!",
                                                                            style: TextStyle(
                                                                                fontSize: 28,
                                                                                color: Colors.white,
                                                                                fontWeight: FontWeight.bold),
                                                                          ),
                                                                          const SizedBox(
                                                                              height: kDefaultPadding / 2),
                                                                          const Text(
                                                                            "Stream thousands of anime series on Pixiepedia, your ultimate destination for high quality anime. Dive into captivating stories, explore new worlds, and unleash your inner otaku. Start your anime adventure now!",
                                                                            style: TextStyle(
                                                                                fontWeight: FontWeight.w500,
                                                                                fontSize: 14,
                                                                                color: Colors.white),
                                                                          ),
                                                                          const SizedBox(
                                                                              height: kDefaultPadding / 1.2),
                                                                          Wrap(
                                                                            children: [
                                                                              Material(
                                                                                color: Colors.transparent,
                                                                                child: InkWell(
                                                                                  borderRadius: BorderRadius.circular(16),
                                                                                  onTap: () {
                                                                                    Share.share('Do you want to watch anime for free? Stream thousands of anime series on Pixiepedia, your ultimate destination for high quality anime. Dive into captivating stories, explore new worlds, and unleash your inner otaku. Start your anime adventure now!\nhttps://pixiepedia.site');
                                                                                  },
                                                                                  child: Ink(
                                                                                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                                                                                    padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                                                                                    child: Row(
                                                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                                                      mainAxisSize: MainAxisSize.min,
                                                                                      children: [
                                                                                        Image.asset("assets/images/contact_icon.png", height: 18),
                                                                                        const SizedBox(width: 6),
                                                                                        const Text(
                                                                                          "Share Now!",
                                                                                          style: TextStyle(fontSize: 12, color: Colors.black),
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                const SizedBox(height: 32),
                                                const InfoSection(
                                                    text:
                                                        "What make Pixiepedia the best site to watch anime free online?",
                                                    body:
                                                        "Content library:\nWe have been adding new and old animes every hour to our library. You can find almost everything here as we've become the largest anime library on the web.\n\nStreaming experience:\nWe have top of the line streaming servers. You can simply choose one that is fast for you.\n\nQuality/Resolution:\nAll our video files are encoded in highest possible resolution. We also have quality setting function that allows every user to enjoy streaming regardless of their internet speed.\n\nUpdates:\nOur content is updated hourly, most of the works done automatically so you will get update as fast as possible.\n\nUser interface:\nWe focus on the simple and easy to use, so you will feel the life is easier here. We also have almost every feature that other anime streaming sites have, but not the opposite.\n\nDevice compatibility:\nPixiepedia works fine on both desktop and mobile devices, even with old browsers, so you can enjoy your anime anywhere you want."),
                                                const InfoSection(
                                                    text:
                                                        "How does watching anime make viewers smarter?",
                                                    body:
                                                        "If the Japanese culture or the storytelling in different manga inspire you, then watching anime will keep you thrilling withstanding the age barrier. Easily like any manga fan, you can turn into anime otaku or the person who is obsessed with anything, here anime for the wonderful adaptations of different manga, not only Japanese but also Korean and Chinese. Good news is that there are many sites, where you can watch anime free besides keeping track of your favorite anime on free streaming website such as GoGoAnime, KissAnime, Pixiepedia, AnimeHeaven etc.\n\nWatching anime can make you learn about a lot of things starting from the Japanese culture to the different shades of human nature, characters, decisions that humans make along with the various other resources to get entertained with creativity.\n\nFrom Sci-Fi to Horror- popular anime online channels such as gogoanime are always in a tough competition to offer the best watching experience to viewers looking forward to the best anime of various genres.\n\nHere, let's take a look at some of the exclusive benefits of watching anime and how the movies make viewers smarter"),
                                                const InfoSection(
                                                    text:
                                                        "A new source of entertainment",
                                                    body:
                                                        "If you love watching movies or reading comics, then the Japanese anime will entertain you. They have got a plethora of anime covering almost all genres. There are plenty of anime movies or series that are created for only adults."),
                                                const InfoSection(
                                                    text:
                                                        "Explore Japanese lifestyle & culture",
                                                    body:
                                                        "Anime teaches the art of the Japanese lifestyle. If you like their way of living, eating and minimal home furnishing, then watching anime will be quite entertaining for you. Even though the subtitles are given in English or any other language, viewers can enjoy the true Japanese essence from any anime they watch."),
                                                const InfoSection(
                                                    text:
                                                        "Audiovisual Manga on your screen",
                                                    body:
                                                        "Do you love reading different South Asian Manga? Then you might love watching the cinematic storytelling of the manga with excellent audiovisual effects. From the creator's perspective, they sometimes do little changes in anime, but mostly the manga is kept intact for the sake of fans. After reading the manga when you see the anime, you can detect the places where the changes are made. Anime makes you think!"),
                                                const InfoSection(
                                                    text: "Have a proper plot",
                                                    body:
                                                        "You can watch anime online whether on free or paid OTT platforms as you can find a proper plot there and you can learn many things such as the different moves of martial arts, human behavior, changing nature, supernatural, and even more.\n\nSo if you're looking for a trustworthy and safe site for your Anime streaming, let's give Pixiepedia a try. And if you like us, please help us to spread the words and do not forget to bookmark our site.\n\nThank you!"),
                                                const SizedBox(height: 64),
                                                Material(
                                                  color: Colors.transparent,
                                                  elevation: 0,
                                                  child: InkWell(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                    splashColor: Colors.white,
                                                    onTap: downloadNow,
                                                    child: Ink(
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(8),
                                                          color: const Color(
                                                              0xffFA627D)),
                                                      padding: const EdgeInsets
                                                              .symmetric(
                                                          vertical: 14),
                                                      child: Center(
                                                        child: Text(
                                                          "Download Now",
                                                          style: Theme.of(
                                                                  context)
                                                              .textTheme
                                                              .labelLarge
                                                              ?.copyWith(
                                                                  color: Colors
                                                                      .white,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontFamily:
                                                                      fFam),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(height: 16),
                                                const DownloadLinks(),
                                                const S64(),
                                                const Text(
                                                  "Do you want a free Pixie-premium membership?",
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                      fontSize: 16,
                                                      color: Color(0xff41FBDA),
                                                      letterSpacing: 1,
                                                      fontWeight:
                                                          FontWeight.w500),
                                                ),
                                                const SizedBox(height: 16),
                                                const CustomText(
                                                  text: "Get In Touch",
                                                  textsize: 36,
                                                  color: Colors.white,
                                                  letterSpacing: 2,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                                const SizedBox(height: 16),
                                                const Wrap(
                                                  children: [
                                                    Text(
                                                      "Share our website on any social media platform, take a screenshot of it after 12 hours then send us your name, userID (can be found inside the popup menu) and done! We will activate your Pixie-premium membership within two days.",
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: TextStyle(
                                                          color: Colors.white,
                                                          letterSpacing: 0.75,
                                                          fontSize: 16),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 24),
                                                InkWell(
                                                  onTap: () async {
                                                    final Uri params = Uri(
                                                      scheme: 'mailto',
                                                      path:
                                                          'info.pixiepedia@gmail.com',
                                                      query:
                                                          "subject=Request for Pixie-premium membership!&body=Hey there, I am [Your Name] here's my userID [user ID] and below is the screenshot of my playstore rating.\n[Anything of your choice]\nRegards\n[Your Name]",
                                                    );
                                                    await launchUrl(params);
                                                  },
                                                  child: Card(
                                                    elevation: 4,
                                                    color:
                                                        const Color(0xff64FFDA),
                                                    shape:
                                                        RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        6)),
                                                    child: Container(
                                                      margin:
                                                          const EdgeInsets.all(
                                                              0.85),
                                                      height:
                                                          size.height * 0.06,
                                                      width: size.height * 0.16,
                                                      alignment:
                                                          Alignment.center,
                                                      decoration: BoxDecoration(
                                                          color: const Color(
                                                              0xff0A192F),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(6)),
                                                      child: const Padding(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal: 8),
                                                        child: Text(
                                                          "Contact Us",
                                                          style: TextStyle(
                                                            color: Color(
                                                                0xff64FFDA),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                const S64(),
                                                Container(
                                                  padding: const EdgeInsets
                                                          .symmetric(
                                                      horizontal: 24,
                                                      vertical: 24),
                                                  decoration: BoxDecoration(
                                                    color: Colors.grey
                                                        .withOpacity(0.16),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16),
                                                  ),
                                                  child: const Text(
                                                    "We do not store any files on our server, we only share link to the media which is already hosted on legal 3rd party services. Copyright © 2023 Pixiepedia. All Rights Reserved",
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                        fontSize: 14,
                                                        height: 1.5,
                                                        color: Colors.white),
                                                  ),
                                                ),
                                                const S64()
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.07,
                      height: MediaQuery.of(context).size.height,
                      //color: Colors.orange,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const RotatedBox(
                            quarterTurns: 45,
                            child: Text(
                              "www.pixiepedia.site",
                              style: TextStyle(
                                color: Color(0xffA8B2D1),
                                letterSpacing: 2,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 16),
                            child: Container(
                              height: 100,
                              width: 2,
                              color: const Color(0xffA8B2D1),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Positioned(
              top: 0,
              child: Container(
                color: primary.withOpacity(0.9),
                // height: size.height * 0.08,
                width: size.width,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset("assets/logo.png",
                              isAntiAlias: true, height: 30),
                          const Spacer(),
                          Padding(
                            padding: const EdgeInsets.only(top: 6, bottom: 6),
                            child: Card(
                              elevation: 4,
                              color: const Color(0xff64FFDA),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6)),
                              child: Container(
                                margin: const EdgeInsets.all(0.85),
                                height: size.height * 0.05,
                                // width: size.height * 0.16,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    color: primary,
                                    borderRadius: BorderRadius.circular(6)),
                                child: MaterialButton(
                                  onPressed: downloadNow,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8),
                                    child: Text(
                                      "Download Now",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge
                                          ?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w600,
                                              fontFamily: fFam),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class S64 extends StatelessWidget {
  const S64({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const SizedBox(height: 64);
  }
}

class DownloadLinks extends StatelessWidget {
  const DownloadLinks({
    super.key,
  });
  googleDownload() {
    final url = Uri.parse("https://pixiepedia.page.link/gdrive");
    launchUrl(url, mode: LaunchMode.externalApplication);
  }

  megaDownload() {
    final url = Uri.parse("https://pixiepedia.page.link/mega");
    launchUrl(url, mode: LaunchMode.externalApplication);
  }

  dropboxDownload() {
    final url = Uri.parse("https://pixiepedia.page.link/dropbox");
    launchUrl(url, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      children: [
        DownloadButton(
            ontap: dropboxDownload, title: "Google Drive", image: "google"),
        DownloadButton(
            ontap: megaDownload, title: "Mega Download", image: "mega"),
        DownloadButton(
            ontap: dropboxDownload, title: "Dropbox Download", image: "dropbox")
      ],
    );
  }
}

class DownloadButton extends StatelessWidget {
  final VoidCallback ontap;
  final String title;
  final String image;
  const DownloadButton(
      {super.key,
      required this.ontap,
      required this.title,
      required this.image});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: ontap,
          child: Ink(
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(16)),
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset("assets/$image.png", height: 18),
                const SizedBox(width: 6),
                Text(
                  title,
                  style: const TextStyle(fontSize: 12, color: Colors.black),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class InfoSection extends StatelessWidget {
  final String text;
  final String body;
  const InfoSection({
    super.key,
    required this.text,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 36, bottom: 18),
          child: Text(
            text,
            style: const TextStyle(
                fontSize: 22,
                height: 1.4,
                fontWeight: FontWeight.w500,
                color: Colors.white),
          ),
        ),
        Text(
          body,
          style:
              const TextStyle(fontSize: 14, height: 1.5, color: Colors.white),
        )
      ],
    );
  }
}
