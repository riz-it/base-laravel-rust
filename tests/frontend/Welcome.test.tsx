import { renderToStaticMarkup } from 'react-dom/server';
import { describe, expect, it } from 'vitest';

import Welcome from '@/pages/Welcome';

describe('Welcome', () => {
    it('renders a generic starter page without WebGPU output', () => {
        const markup = renderToStaticMarkup(<Welcome laravelVersion="0.1.4" />);

        expect(markup).toContain('Laravel for Rust Starter');
        expect(markup).toContain('Documentation');
        expect(markup).not.toContain('<canvas');
    });
});
