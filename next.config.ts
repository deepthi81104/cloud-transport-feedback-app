import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  output: 'standalone',
  // Skip build-time data fetching for API routes
  generateBuildId: async () => {
    return 'build-' + Date.now();
  },
};

export default nextConfig;
