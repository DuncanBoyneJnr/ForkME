<script lang="ts">
	import '../app.css';
	import { onMount } from 'svelte';
	import { goto } from '$app/navigation';
	import Header from '$lib/components/Header.svelte';
	import Footer from '$lib/components/Footer.svelte';

	// Handle GitHub Pages 404 redirect for SPA routing
	onMount(() => {
		const redirectPath = sessionStorage.getItem('redirectPath');
		if (redirectPath && redirectPath !== '/') {
			sessionStorage.removeItem('redirectPath');
			goto(redirectPath);
		}
	});
</script>

<svelte:head>
	<title>Your Name - Your Title</title>
	<!-- TODO: Add your analytics script here if needed -->
	<!-- <script defer src="https://cloud.umami.is/script.js" data-website-id="YOUR_ID"></script> -->
</svelte:head>

<div class="min-h-screen flex flex-col">
	<a href="#main" class="sr-only focus:not-sr-only focus:fixed focus:top-4 focus:left-4 focus:z-[100] focus:px-4 focus:py-2 focus:bg-accent focus:text-white focus:font-medium focus:rounded-lg">
		Skip to main content
	</a>
	<Header />
	<main id="main" class="flex-1">
		<slot />
	</main>
	<Footer />
</div>
