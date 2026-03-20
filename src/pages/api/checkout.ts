import type { APIRoute } from 'astro';

export const POST: APIRoute = async ({ request }) => {
  // Mock checkout endpoint — returns a pending URL
  // Replace with real Stripe integration when keys are available
  const body = await request.json().catch(() => ({}));

  return new Response(
    JSON.stringify({
      url: '#checkout-pending',
      message: 'Your order has been received. We will contact you to arrange collection in Zurich.',
      items: body.items || [],
    }),
    {
      status: 200,
      headers: {
        'Content-Type': 'application/json',
      },
    }
  );
};
