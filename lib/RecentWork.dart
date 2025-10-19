class RecentWork {
  final String image, category, title, desc;
  final int id;

  RecentWork(
      {required this.id,
      required this.image,
      required this.category,
      required this.title,
      required this.desc});
}

// Demo List of my works
List<RecentWork> recentWorks = [
  RecentWork(
    id: 1,
    title: "One Piece",
    category: "#1 Spotlight",
    desc:
        "An epic saga of adventure on the high seas, the original adventures of Monkey D. Luffy, the king of pirates.",
    image: "assets/onepiece.png",
  ),
  RecentWork(
    id: 2,
    title: "Chainsaw Man",
    category: "#2 Spotlight",
    desc:
        "Chainsaw Man is a much-anticipated anime about a guy who turns into a living chainsaw and hunts devils.",
    image: "assets/chainsawman.png",
  ),
  RecentWork(
    id: 3,
    title: "Attack on Titan",
    category: "#3 Spotlight",
    desc:
        "Set in the post-apocalyptic world where remains of humanity live behind the walls protecting them from humanoids.",
    image: "assets/attackontitan.png",
  ),
  RecentWork(
    id: 4,
    title: "Demon Slayer",
    category: "#4 Spotlight",
    desc:
        "A young boy living in Taisho-era Japan who becomes the sole survivor after demons kill his family.",
    image: "assets/demonslayer.png",
  ),
  RecentWork(
    id: 5,
    title: "Naruto",
    category: "#5 Spotlight",
    desc:
        "Naruto is a ninja-in-training with amusing wild antics. He's passionate about becoming the world's greatest ninja ever.",
    image: "assets/naruto.png",
  ),
  RecentWork(
    id: 6,
    title: "Death Note",
    category: "#6 Spotlight",
    desc:
        "Extremely brilliant but bored high-school student. Until the day he accidentally encounters the Death Note.",
    image: "assets/deathnote.png",
  ),
];
