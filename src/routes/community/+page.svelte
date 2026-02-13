<script lang="ts">
	import { Calendar, MapPin, Users, Target, Sparkles, ExternalLink } from 'lucide-svelte';

	// TODO: Replace with your own community project details
	const highlights = [
		{
			icon: Calendar,
			title: 'Regular Meetups',
			description: 'Monthly or weekly events'
		},
		{
			icon: MapPin,
			title: 'Your City',
			description: 'Your region or online'
		},
		{
			icon: Users,
			title: 'Free to Join',
			description: 'Community-focused'
		},
		{
			icon: Target,
			title: 'All Levels',
			description: 'From beginners to experts'
		}
	];
</script>

<svelte:head>
	<title>Community - Your Name</title>
	<meta name="description" content="Community projects and initiatives." />
</svelte:head>

<section class="py-16">
	<div class="container-custom">
		<div class="max-w-4xl mx-auto text-center mb-16">
			<div class="inline-flex items-center gap-2 px-4 py-2 bg-accent/10 text-accent rounded-full text-sm font-medium mb-6">
				<Sparkles class="w-4 h-4" aria-hidden="true" />
				Community
			</div>
			<h1 class="text-4xl md:text-5xl font-bold text-text mb-4">
				Your Community Project
			</h1>
			<p class="text-xl text-muted">
				A brief description of your community initiative or project.
			</p>
		</div>

		<!-- Highlights -->
		<div class="grid sm:grid-cols-2 lg:grid-cols-4 gap-6 mb-16">
			{#each highlights as { icon: Icon, title, description }}
				<div class="card p-6 text-center">
					<div class="w-12 h-12 bg-accent/10 rounded-lg flex items-center justify-center mx-auto mb-4">
						<Icon class="w-6 h-6 text-accent" aria-hidden="true" />
					</div>
					<h3 class="font-semibold text-text mb-1">{title}</h3>
					<p class="text-sm text-muted">{description}</p>
				</div>
			{/each}
		</div>

		<!-- About -->
		<div class="max-w-4xl mx-auto mb-16">
			<div class="card p-8 md:p-10">
				<h2 class="text-2xl font-bold text-text mb-6">About This Project</h2>
				<div class="space-y-4 text-muted">
					<p>
						Write about why you started this community project, what it means to you,
						and what you hope to achieve.
					</p>
					<p>
						Share the story behind it - what inspired you, what challenges you've faced,
						and what impact it's had.
					</p>
				</div>
			</div>
		</div>

		<!-- CTA -->
		<div class="max-w-4xl mx-auto">
			<div class="card p-8 text-center bg-gradient-to-br from-accent/5 to-accent2/5 border-accent/20">
				<Sparkles class="w-12 h-12 text-accent mx-auto mb-4" aria-hidden="true" />
				<h2 class="text-2xl font-bold text-text mb-2">Get Involved</h2>
				<p class="text-muted mb-6 max-w-xl mx-auto">
					Want to join or contribute? Visit the official page for more details.
				</p>
				<!-- TODO: Replace with your community project URL -->
				<a href="/contact" class="btn-primary">
					Learn More
					<ExternalLink class="w-4 h-4 ml-2" aria-hidden="true" />
				</a>
			</div>
		</div>
	</div>
</section>
