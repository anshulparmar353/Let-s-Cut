import 'package:flutter/material.dart';

class BarberShopDetailsPage extends StatelessWidget {
  const BarberShopDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      bottomNavigationBar: _bottomButton(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// HERO IMAGE
              Stack(
                children: [
                  SizedBox(
                    height: 420,
                    width: double.infinity,
                    child: ShaderMask(
                      shaderCallback: (rect) {
                        return const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.white,
                            Colors.white,
                            Colors.transparent,
                          ],
                          stops: [0, 0.7, 1],
                        ).createShader(rect);
                      },
                      blendMode: BlendMode.dstIn,
                      child: Image.network(
                        "https://images.unsplash.com/photo-1622286342621-4bd786c2447c",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  /// TOP ACTIONS
                  Positioned(
                    top: 18,
                    left: 18,
                    right: 18,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _topButton(Icons.arrow_back_rounded),
                        Row(
                          children: [
                            _topButton(Icons.favorite_border_rounded),
                            const SizedBox(width: 12),
                            _topButton(Icons.share_rounded),
                          ],
                        ),
                      ],
                    ),
                  ),

                  /// TITLE AREA
                  Positioned(
                    bottom: 30,
                    left: 24,
                    right: 24,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Expanded(
                              child: Text(
                                "The Crown Barber",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 40,
                                  height: 1,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),

                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: const Text(
                                "Open",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 18),

                        Row(
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              color: Color(0xFFD4AF37),
                              size: 22,
                            ),
                            const SizedBox(width: 4),
                            const Text(
                              "4.9",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 17,
                              ),
                            ),
                            Text(
                              " (248 reviews)",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              "•",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.4),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Icon(
                              Icons.location_on_outlined,
                              color: Colors.white.withOpacity(0.7),
                              size: 20,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              "2.4 km",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              color: Colors.white.withOpacity(0.7),
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                "123 Madison Avenue, New York, NY",
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.85),
                                  fontSize: 16,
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

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),

                    /// ABOUT
                    const Text(
                      "About",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 18),

                    Text(
                      "The Crown Barber offers a premium grooming experience in the heart of Manhattan. Our master barbers combine traditional techniques with modern styling to deliver exceptional results. Step into our luxury salon atmosphere and experience the art of grooming at its finest.",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 17,
                        height: 1.8,
                      ),
                    ),

                    const SizedBox(height: 32),

                    /// INFO GRID
                    GridView.count(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      crossAxisCount: 2,
                      childAspectRatio: 1.1,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      children: const [
                        InfoCard(
                          icon: Icons.access_time_rounded,
                          title: "Working Hours",
                          value: "9AM - 8PM",
                        ),
                        InfoCard(
                          icon: Icons.workspace_premium_rounded,
                          title: "Experience",
                          value: "15+ Years",
                        ),
                        InfoCard(
                          icon: Icons.attach_money_rounded,
                          title: "Starting Price",
                          value: "From \$35",
                        ),
                        InfoCard(
                          icon: Icons.timer_outlined,
                          title: "Avg Wait Time",
                          value: "15-20 min",
                        ),
                      ],
                    ),

                    const SizedBox(height: 40),

                    /// SERVICES
                    const Text(
                      "Services",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const ServiceTile(
                      title: "Classic Haircut",
                      subtitle: "Traditional precision cut with styling",
                      duration: "45 min",
                      price: "\$45",
                    ),

                    const SizedBox(height: 16),

                    const ServiceTile(
                      title: "Beard Sculpting",
                      subtitle: "Professional beard trim and shaping",
                      duration: "30 min",
                      price: "\$35",
                    ),

                    const SizedBox(height: 16),

                    const ServiceTile(
                      title: "Premium Shave",
                      subtitle: "Hot towel treatment with luxury products",
                      duration: "40 min",
                      price: "\$50",
                    ),

                    const SizedBox(height: 16),

                    const ServiceTile(
                      title: "Hair & Beard Combo",
                      subtitle: "Complete grooming experience",
                      duration: "60 min",
                      price: "\$75",
                    ),

                    const SizedBox(height: 40),

                    /// BARBERS
                    const Text(
                      "Our Barbers",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const BarberCard(
                      image: "https://randomuser.me/api/portraits/men/36.jpg",
                      name: "Marcus Williams",
                      specialty: "Master Barber",
                      years: "12 years",
                      rating: "4.9",
                      available: true,
                    ),

                    const SizedBox(height: 18),

                    const BarberCard(
                      image: "https://randomuser.me/api/portraits/men/52.jpg",
                      name: "James Chen",
                      specialty: "Fade Specialist",
                      years: "8 years",
                      rating: "4.8",
                      available: true,
                    ),

                    const SizedBox(height: 18),

                    const BarberCard(
                      image: "https://randomuser.me/api/portraits/men/61.jpg",
                      name: "David Rodriguez",
                      specialty: "Classic Cuts",
                      years: "15 years",
                      rating: "5",
                      available: false,
                    ),

                    const SizedBox(height: 40),

                    /// REVIEWS
                    const Text(
                      "Customer Reviews",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const ReviewCard(
                      name: "Michael Thompson",
                      review:
                          "Exceptional service! The attention to detail is unmatched. Best barber experience I've had in years.",
                      time: "2 days ago",
                    ),

                    const SizedBox(height: 18),

                    const ReviewCard(
                      name: "Robert Lee",
                      review:
                          "Premium atmosphere and skilled barbers. Worth every penny. The hot towel treatment is incredible.",
                      time: "1 week ago",
                    ),

                    const SizedBox(height: 18),

                    const ReviewCard(
                      name: "Alex Martinez",
                      review:
                          "Great cuts and professional service. The only downside is the wait time during peak hours.",
                      time: "2 weeks ago",
                    ),

                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _topButton(IconData icon) {
    return Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.45),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Icon(icon, color: Colors.white),
    );
  }

  Widget _bottomButton() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
      decoration: BoxDecoration(
        color: Colors.black,
        border: Border(top: BorderSide(color: Colors.white.withOpacity(0.05))),
      ),
      child: SizedBox(
        height: 62,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFD4AF37),
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            ),
          ),
          onPressed: () {},
          child: const Text(
            "Book Appointment",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
        ),
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const InfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFFD4AF37), size: 28),
          const Spacer(),
          Text(
            title,
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class ServiceTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String duration;
  final String price;

  const ServiceTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.duration,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Text(
                      duration,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      price,
                      style: const TextStyle(
                        color: Color(0xFFD4AF37),
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            height: 52,
            width: 52,
            decoration: BoxDecoration(
              color: const Color(0xFF1D1D1D),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_forward_ios_rounded,
              color: Colors.white,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }
}

class BarberCard extends StatelessWidget {
  final String image;
  final String name;
  final String specialty;
  final String years;
  final String rating;
  final bool available;

  const BarberCard({
    super.key,
    required this.image,
    required this.name,
    required this.specialty,
    required this.years,
    required this.rating,
    required this.available,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 36, backgroundImage: NetworkImage(image)),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "$specialty • $years",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.75),
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      color: Color(0xFFD4AF37),
                      size: 18,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      rating,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: available
                            ? Colors.green.withOpacity(0.15)
                            : Colors.white10,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        available ? "Available" : "Busy",
                        style: TextStyle(
                          color: available
                              ? Colors.greenAccent
                              : Colors.white70,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1D1D1D),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onPressed: () {},
            child: const Text("View"),
          ),
        ],
      ),
    );
  }
}

class ReviewCard extends StatelessWidget {
  final String name;
  final String review;
  final String time;

  const ReviewCard({
    super.key,
    required this.name,
    required this.review,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: const Color(0xFFD4AF37),
                child: Text(
                  name[0],
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: Color(0xFFD4AF37),
                          size: 18,
                        ),
                        const Icon(
                          Icons.star_rounded,
                          color: Color(0xFFD4AF37),
                          size: 18,
                        ),
                        const Icon(
                          Icons.star_rounded,
                          color: Color(0xFFD4AF37),
                          size: 18,
                        ),
                        const Icon(
                          Icons.star_rounded,
                          color: Color(0xFFD4AF37),
                          size: 18,
                        ),
                        const Icon(
                          Icons.star_rounded,
                          color: Color(0xFFD4AF37),
                          size: 18,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          time,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.55),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Text(
            review,
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 16,
              height: 1.7,
            ),
          ),
        ],
      ),
    );
  }
}
