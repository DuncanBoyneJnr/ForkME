<script lang="ts">
	import { Github, Linkedin, Youtube, ArrowRight, Mic } from 'lucide-svelte';

	// TODO: Replace with your own social links
	const socialLinks = [
		{ href: 'https://github.com/your-username', icon: Github, label: 'GitHub' },
		{ href: 'https://linkedin.com/in/your-username', icon: Linkedin, label: 'LinkedIn' },
		{ href: 'https://youtube.com/@your-channel', icon: Youtube, label: 'YouTube' }
	];
</script>

<section class="py-20 md:py-28">
	<div class="container-custom">
		<div class="flex flex-col md:flex-row items-center gap-12">
			<!-- Profile Image -->
			<div class="flex-shrink-0">
				<div class="w-48 h-48 md:w-64 md:h-64 rounded-full bg-gradient-to-br from-accent to-accent2 p-1">
					<div class="w-full h-full rounded-full bg-surface flex items-center justify-center overflow-hidden">
						<!-- TODO: Add your profile image to /static/profile.jpg -->
						<img src="/profile.jpg" alt="Your Name" class="w-full h-full object-cover" />
					</div>
				</div>
			</div>

			<!-- Content -->
			<div class="flex-1 text-center md:text-left">
				<h1 class="text-4xl md:text-5xl lg:text-6xl font-bold text-text mb-4">
					Your Name
				</h1>
				<p class="text-xl md:text-2xl text-accent font-medium mb-2">
					Your Title / Role
				</p>
				<p class="text-base text-muted mb-6">
					A short tagline about what you do or who you are.
				</p>
				<p class="text-lg text-muted mb-8 max-w-2xl">
					A brief description of your work, passion, or mission. Make it personal and engaging.
				</p>

				<!-- CTA Buttons -->
				<div class="flex flex-col sm:flex-row gap-4 justify-center md:justify-start mb-8">
					<a href="/contact" class="btn-primary">
						Get in Touch
						<ArrowRight class="w-4 h-4 ml-2" />
					</a>
					<!-- TODO: Replace with your own speaking profile or remove if not needed -->
					<a href="/about" class="btn-secondary">
						<Mic class="w-4 h-4 mr-2" />
						Learn More
					</a>
				</div>

				<!-- Social Links -->
				<div class="flex items-center justify-center md:justify-start space-x-4">
					{#each socialLinks as { href, icon: Icon, label }}
						<a
							{href}
							target="_blank"
							rel="noopener noreferrer"
							class="p-2 rounded-lg text-muted hover:text-accent hover:bg-border transition-colors"
							aria-label={label}
						>
							<Icon class="w-6 h-6" />
						</a>
					{/each}
				</div>
			</div>
		</div>
	</div>
</section>
