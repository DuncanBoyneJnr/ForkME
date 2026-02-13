<script lang="ts">
	import { Mic, Users, BarChart3, Sparkles, ExternalLink } from 'lucide-svelte';

	// TODO: Replace with your own skills
	const skills = [
		'Skill 1',
		'Skill 2',
		'Skill 3',
		'Skill 4',
		'Skill 5',
		'Skill 6',
		'Skill 7',
		'Skill 8'
	];

	// TODO: Replace with your own highlights
	const highlights = [
		{
			icon: BarChart3,
			title: 'Your Role',
			description: 'A brief description of what you do professionally'
		},
		{
			icon: Mic,
			title: 'Speaker',
			description: 'Speaking at conferences and events'
		},
		{
			icon: Users,
			title: 'Community',
			description: 'Involved in community initiatives'
		},
		{
			icon: Sparkles,
			title: 'Creator',
			description: 'Building projects and sharing knowledge'
		}
	];
</script>

<svelte:head>
	<title>About - Your Name</title>
	<meta name="description" content="Learn about Your Name and what they do." />
</svelte:head>

<section class="py-16">
	<div class="container-custom">
		<!-- Header -->
		<div class="max-w-4xl mx-auto text-center mb-16">
			<h1 class="text-4xl md:text-5xl font-bold text-text mb-4">About Me</h1>
			<p class="text-lg text-muted italic">
				A memorable quote or tagline that represents you.
			</p>
		</div>

		<!-- Bio Section -->
		<div class="max-w-4xl mx-auto mb-16">
			<div class="flex flex-col md:flex-row gap-12 items-start">
				<!-- Profile Image -->
				<div class="flex-shrink-0 mx-auto md:mx-0">
					<div class="w-48 h-48 rounded-2xl bg-gradient-to-br from-accent to-accent2 p-1">
						<div class="w-full h-full rounded-2xl bg-surface flex items-center justify-center overflow-hidden">
							<!-- TODO: Add your profile image to /static/profile.jpg -->
							<img src="/profile.jpg" alt="Your Name" class="w-full h-full object-cover" />
						</div>
					</div>
				</div>

				<!-- Bio Content -->
				<div class="flex-1">
					<h2 class="text-2xl font-bold text-text mb-4">Hi, I'm [Your Name]</h2>
					<div class="space-y-4 text-muted">
						<p>
							Write your professional bio here. Talk about what you do, what drives you,
							and what you're passionate about.
						</p>
						<p>
							Share a bit about your background, your journey, and what makes you unique.
							This is your space to connect with visitors on a personal level.
						</p>
						<p>
							Don't be afraid to show personality. People connect with authenticity.
						</p>
						<p class="font-semibold text-text">
							Make it memorable.
						</p>
					</div>
				</div>
			</div>
		</div>

		<!-- Highlights -->
		<div class="mb-16">
			<h2 class="text-2xl font-bold text-text text-center mb-8">What I Do</h2>
			<div class="grid sm:grid-cols-2 lg:grid-cols-4 gap-6">
				{#each highlights as { icon: Icon, title, description }}
					<div class="card p-6 text-center transition-all duration-300 hover:-translate-y-1 hover:border-accent/50">
						<div class="w-12 h-12 bg-accent/10 rounded-lg flex items-center justify-center mx-auto mb-4">
							<Icon class="w-6 h-6 text-accent" aria-hidden="true" />
						</div>
						<h3 class="font-semibold text-text mb-2">{title}</h3>
						<p class="text-sm text-muted">{description}</p>
					</div>
				{/each}
			</div>
		</div>

		<!-- Skills -->
		<div class="max-w-4xl mx-auto mb-16">
			<h2 class="text-2xl font-bold text-text text-center mb-8">Skills & Expertise</h2>
			<div class="flex flex-wrap justify-center gap-3">
				{#each skills as skill}
					<span class="px-4 py-2 bg-surface border border-border text-muted rounded-lg text-sm font-medium hover:border-accent/50 transition-colors">
						{skill}
					</span>
				{/each}
			</div>
		</div>

		<!-- Speaking / CTA -->
		<div class="max-w-4xl mx-auto">
			<div class="card p-8 text-center bg-gradient-to-br from-accent/5 to-accent2/5 border-accent/20">
				<Mic class="w-12 h-12 text-accent mx-auto mb-4" aria-hidden="true" />
				<h2 class="text-2xl font-bold text-text mb-2">Want to Collaborate?</h2>
				<p class="text-muted mb-6 max-w-xl mx-auto">
					I'm always open to new opportunities, collaborations, and conversations.
					Feel free to reach out!
				</p>
				<a href="/contact" class="btn-primary">
					Get in Touch
					<ExternalLink class="w-4 h-4 ml-2" aria-hidden="true" />
				</a>
			</div>
		</div>
	</div>
</section>
