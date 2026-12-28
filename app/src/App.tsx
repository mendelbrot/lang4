import { Route, Routes } from 'react-router'
import { GlobalNavFab } from './components/GlobalNavFab'
import { LandingPage } from './features/landing/LandingPage'
import { ContentPage } from './features/pages/ContentPage'
import { SearchPage } from './features/search/SearchPage'
import { ExploreRootPage } from './features/explore/ExploreRootPage'
import { ExploreCategoryPage } from './features/explore/ExploreCategoryPage'
import { ExploreGroupPage } from './features/explore/ExploreGroupPage'
import { ExploreWordPage } from './features/explore/ExploreWordPage'
import { ExportPage } from './features/export/ExportPage'
import { SignInPage } from './features/auth/SignInPage'

export default function App() {
  return (
    <>
      <Routes>
        <Route path="/" element={<LandingPage />} />
        <Route path="/page/:slug" element={<ContentPage />} />
        <Route path="/search" element={<SearchPage />} />
        <Route path="/explore" element={<ExploreRootPage />} />
        <Route path="/explore/category/:slug" element={<ExploreCategoryPage />} />
        <Route path="/explore/group/:slug" element={<ExploreGroupPage />} />
        <Route path="/explore/word/:id" element={<ExploreWordPage />} />
        <Route path="/export" element={<ExportPage />} />
        <Route path="/signin" element={<SignInPage />} />
      </Routes>
      <GlobalNavFab />
    </>
  )
}
